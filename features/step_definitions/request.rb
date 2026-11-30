require 'json'
require 'active_support'
require 'active_support/time'
require 'digest'

require_relative '../scenarios_model_mapping'

SLEEP_AFTER_REQUEST = ENV.has_key?("SLEEP_AFTER_REQUEST") ? ENV["SLEEP_AFTER_REQUEST"].to_i : 0
WebMock::Config.instance.query_values_notation = :flat_array

module APIWorld
  def api
    DatadogAPIClient::Core
  end

  # package-mapping.json maps each monolith "vN.<Class>.<method>" to its split namespace and class,
  # so an operation moved by x-datadog-package-tag resolves to its new class.
  def package_mapping
    $package_mapping ||= JSON.parse(File.read(File.expand_path('../../package-mapping.json', __dir__))).to_h do |record|
      version, api_name, method = record.fetch('monolith').split('.')
      [[version, api_name, GeneratedCode.normalize_identifier(method)], record]
    end
  end

  def package_record(version, api_name, operation_id)
    package_mapping.fetch(["v#{version}", api_name, GeneratedCode.normalize_identifier(operation_id)]) do
      raise NameError, "No split package operation for v#{version}.#{api_name}.#{operation_id} in package-mapping.json"
    end
  end

  def package_api(version, api_name, operation_id, client, scenario: true)
    record = package_record(version, api_name, operation_id)
    @api_namespace = record.fetch('namespace') if scenario
    Object.const_get(record.fetch('namespace')).const_get(record.fetch('class')).new(client)
  end

  def configuration
    @configuration ||= from_env(api::Configuration.new)
  end

  def from_env(configuration)
    configuration.configure do |c|
      if ENV.key? 'DD_TEST_SERVER_URL' then
        uri = URI(ENV['DD_TEST_SERVER_URL'])
        name = uri.host
        name += ":#{uri.port}" unless [80, 443].include?(uri.port)
        c.server_index = 1
        c.server_variables[:name] = name
        c.server_variables[:protocol] = uri.scheme
      elsif ENV.key? 'DD_TEST_SITE' then
        c.server_index = 2
        c.server_variables[:site] = ENV['DD_TEST_SITE']
      end

      if ENV.key? 'DEBUG' then
        c.debugging = true if ENV['DEBUG'].downcase == "true" else false
      end

      c.enable_retry = true
    end
    configuration
  end

  def api_client
    @api_client ||= add_test_server_session(api::APIClient.new(configuration))
  end

  def api_error
    api::APIError
  end

  def sleep_after_request
    sleep SLEEP_AFTER_REQUEST unless ENV["RECORD"] == "false" || SLEEP_AFTER_REQUEST <= 0
  end

  def unique
    now = Time.now.utc
    scenario_name = @scenario.name.gsub(/[^A-Za-z0-9]+/, '_')[0, 100]
    prefix = ENV["RECORD"] == "none" && !test_server_enabled? ? "Test-Ruby" : "Test"
    @unique ||= "#{prefix}-#{scenario_name}-#{now.to_i}"
  end

  def fixtures
    u = unique
    u_hash = Digest::SHA256.hexdigest(u)[0, 16]
    alnum = u.gsub(/[^A-Za-z0-9]+/, '')
    @fixtures ||= {
      "unique": u,
      "unique_lower": u.downcase,
      "unique_upper": u.upcase,
      "unique_alnum": alnum,
      "unique_lower_alnum": alnum.downcase,
      "unique_upper_alnum": alnum.upcase,
      "unique_hash": u_hash,
      "timestamp": relative_time(false),
      "timeISO": relative_time(true),
      "uuid": generate_uuid(Time.now.utc),
    }
  end

  def generate_uuid(now)
    now.to_i.to_s[0, 8] + "-0000-0000-0000-" + now.to_i.to_s[0, 10] + "00"
  end

  def relative_time(iso)
    time_re = /now( *([+-]) *(\d+)([smhdMy]))?/
    lambda { |arg|
      ret = Time.now.utc
      m = arg.match time_re
      if m
        if m[1]
          num = (m[2] + m[3]).to_i
          unit = m[4]
          case unit
          when "s"
            ret += num.second
          when "m"
            ret += num.minute
          when "h"
            ret += num.hour
          when "d"
            ret += num.day
          when "M"
            ret += num.month
          when "y"
            ret += num.year
          end
        end
        return ret.rfc3339(3) if iso
        return ret.to_i
      end
      nil
    }
  end

  def opts
    @opts ||= {}
  end

  def path_parameters
    @path_parameters ||= {}
  end

  def test_features_root
    File.expand_path('..', __dir__)
  end

  def generated_operation_method(api_instance, operation_id)
    method_name = GeneratedCode.find_identifier(
      operation_id,
      api_instance.public_methods.grep(/_with_http_info$/)
    ) { |name| name.to_s.delete_suffix('_with_http_info') }
    raise NameError, "No generated API method for #{operation_id.inspect} on #{api_instance.class}" unless method_name

    api_instance.method(method_name)
  end

  def scenario_parameter_name(name, api_version = @api_version, operation_id = @operation_id)
    parameters = ScenariosModelMappings.fetch("v#{api_version}.#{operation_id}").keys
    GeneratedCode.find_identifier(name, parameters) ||
      raise(NameError, "No generated parameter for #{name.inspect} on v#{api_version}.#{operation_id}")
  end

  def undo_operations
    return @undo_operations if @undo_operations
    @undo_operations = {}
    Dir.glob(File.join(test_features_root, "v*", 'undo.json')).each do |undo_path|
      m = File.expand_path(undo_path).match /features\/v(?<version>\d+)\/.*/
      version = m[:version]
      @undo_operations[version] = {}
      JSON.parse(File.read(undo_path)).each do |operation_id, settings|
        @undo_operations[version][GeneratedCode.normalize_identifier(operation_id)] = settings["undo"]
      end
    end
    @undo_operations
  end

  # Takes a tag name and converts it into an API class name by removing spaces and dashes, then appending "API"
  # For example: "Logs-Archive" -> "LogsArchiveAPI"
  # @param name [String] The tag name to convert
  # @return [String] The API class name
  def build_api_name(name)
    name.gsub(/[\s-]/, '') + "API"
  end

  def build_undo_for(version, operation_id, api_name = @api_name, api_client = nil)
    operation = undo_operations
    raise "missing x-undo for #{version}" unless operation.key? version
    operation = operation[version]
    operation_key = GeneratedCode.normalize_identifier(operation_id)
    raise "missing x-undo for #{version}: #{operation_id}" unless operation.key? operation_key
    operation = operation[operation_key]
    raise "update x-undo for #{version}: #{operation_id}" unless operation["type"]

    return if operation["type"] != "unsafe"

    if operation["tag"] != nil
      undo_tag = operation["tag"]
      api_name = build_api_name(undo_tag)
      undo_api = api
      undo_configuration = from_env(undo_api::Configuration.new)
      undo_configuration.api_key = ENV["DD_TEST_CLIENT_API_KEY"]
      undo_configuration.application_key = ENV["DD_TEST_CLIENT_APP_KEY"]
      api_client = undo_api::APIClient.new undo_configuration
      add_test_server_session(api_client)
    end

    api_client ||= @api_instance.api_client
    api_instance = package_api(version, api_name, operation["operationId"], api_client, scenario: false)
    method = generated_operation_method(api_instance, operation["operationId"])
    operation_name = method.name.to_s.delete_suffix('_with_http_info')

    lambda do |response, request|
      args = operation["parameters"].map do |p|
        origin = p["origin"] || "response"

        if origin == "path"
          # Extract from path parameters
          if p["source"]
            param_name = p["source"]
            path_parameter = @path_parameters&.find do |name, _value|
              GeneratedCode.same_identifier?(name, param_name)
            end
            if path_parameter
              [p["name"].to_sym, path_parameter.last]
            else
              warn "Path parameter '#{param_name}' not found"
              nil
            end
          else
            warn "Path origin requires 'source' field"
            nil
          end
        else
          if origin == "request"
            data = request[0]
          else
            data = response
          end
          if p["source"]
            [p["name"].to_sym, data.lookup(p["source"])]
          elsif p["template"]
            puts p["name"].to_sym
            [p["name"].to_sym,  p["template"].templated(data)]
          end
        end
      end.compact.to_h
      params = method.parameters.select { |p| p[0] == :req }.map { |p| args.delete(p[1]) }

      # The split core starts with no unstable keys, so enable the operation unconditionally.
      api_instance.api_client.config.unstable_operations["v#{@api_version}.#{operation_name}".to_sym] = true
      lambda { method.call(*params) }
    end
  end

  def build_given(api_version, operation)
    api_name = build_api_name(operation["tag"])

    # make sure we have a fresh instance of API client and configuration
    given_api = api
    given_configuration = from_env(given_api::Configuration.new)
    given_configuration.api_key = ENV["DD_TEST_CLIENT_API_KEY"]
    given_configuration.application_key = ENV["DD_TEST_CLIENT_APP_KEY"]
    given_api_client = given_api::APIClient.new given_configuration
    add_test_server_session(given_api_client)
    given_api_instance = package_api(api_version, api_name, operation["operationId"], given_api_client, scenario: false)
    method = generated_operation_method(given_api_instance, operation["operationId"])
    operation_name = method.name.to_s.delete_suffix('_with_http_info')

    # find undo method
    undo_builder = build_undo_for(api_version, operation_name, api_name, given_api_client)

    # enable unstable operation
    given_configuration.unstable_operations["v#{@api_version}.#{operation_name}".to_sym] = true

    # perform operation
    args = operation["parameters"].map do |p|
      result = JSON.parse(p["value"].templated fixtures) if p.key? "value"
      result = fixtures.lookup(p["source"]) if p.key? "source"
      model = ScenariosModelMappings["v#{api_version}.#{operation["operationId"]}"][p["name"]]
      if model == 'File'
        result = {p["name"].to_sym => File.open(File.join(test_features_root, "v" + api_version, result))}
      end
      result
    end if operation["parameters"]

    # Store path parameters for undo operations
    # Path parameters are required positional parameters that are not the body
    if operation["parameters"] && args
      required_params = method.parameters.select { |p| p[0] == :req }

      operation["parameters"].each_with_index do |p, index|
        # Only store if:
        # 1. Index is within required params range
        # 2. Parameter is not named "body" (body is required but not a path param)
        if index < required_params.length && p["name"] != "body"
          param_value = args[index]
          # Store both forms for compatibility with undo lookup.
          path_parameters[p["name"]] = param_value
          path_parameters[p["name"].to_sym] = param_value
        end
      end
    end

    result = method.call(*args)[0]

    # register undo method
    @undo << undo_builder.call(result, args) if undo_builder

    # optional re-shaping
    result = result.lookup(operation['source']) if operation.key? 'source'

    # store response in fixtures
    fixtures[operation['key'].to_sym] = result if operation.key? 'key'

    # wait for resource propagation
    sleep_after_request

    result
  end

  def model_builder(param, obj, schema = nil)
    model = if schema
      test_runner_model(schema)
    else
      ScenariosModelMappings["v#{@api_version}.#{@operation_id}"][param]
    end
    if model == 'File'
      return File.open(File.join(test_features_root, "v" + @api_version, obj))
    end
    @api_client.convert_to_type(obj, model, @api_namespace)
  end
end

World(APIWorld)


Given('a valid "apiKeyAuth" key in the system') do
  configuration.api_key = ENV["DD_TEST_CLIENT_API_KEY"]
end

Given('a valid "appKeyAuth" key in the system') do
  configuration.application_key = ENV["DD_TEST_CLIENT_APP_KEY"]
end

Given(/^an instance of "([^"]+)" API$/) do |api_name|
  # The split class depends on the operation too, so the request step builds the instance.
  @api_name = build_api_name(api_name)
end

Given('operation {string} enabled') do |name|
  operation_name = package_record(@api_version, @api_name, name).fetch('method')
  configuration.unstable_operations["v#{@api_version}.#{operation_name}".to_sym] = true
end

Given(/^body with value (.*)$/) do |body|
  next if test_runner_enabled?

  body_hash = JSON.parse(body.templated(fixtures), {:symbolize_names => true})
  opts[:body] = model_builder("body", body_hash)
end

Given(/^body from file "(.*)"$/) do |file|
  next if test_runner_enabled?

  body = File.read(File.join(test_features_root, "v" + @api_version, file))
  body_hash = JSON.parse(body.templated(fixtures), {:symbolize_names => true})
  opts[:body] = model_builder("body", body_hash)
end

Given(/^request contains "([^"]+)" parameter from "([^"]+)"$/) do |parameter_name, fixture_path|
  next if test_runner_enabled?

  ruby_name = scenario_parameter_name(parameter_name)
  param_value = model_builder(ruby_name, fixtures.lookup(fixture_path))
  param_key = ruby_name.to_sym
  opts[param_key] = param_value
  # Store in path_parameters for undo operations with both naming variants.
  path_parameters[parameter_name] = param_value
  path_parameters[param_key] = param_value
end

Given(/^request contains "([^"]+)" parameter with value (.+)$/) do |parameter_name, value|
  next if test_runner_enabled?

  ruby_name = scenario_parameter_name(parameter_name)
  param_value = model_builder(ruby_name, JSON.parse(value.templated fixtures))
  param_key = ruby_name.to_sym
  opts[param_key] = param_value
  # Store in path_parameters for undo operations with both naming variants.
  path_parameters[parameter_name] = param_value
  path_parameters[param_key] = param_value
end

Given(/^new "([^"]+)" request$/) do |name|
  next if test_runner_enabled?

  @operation_id = name
  @api_instance = package_api(@api_version, @api_name, name, api_client)
  @api_method = generated_operation_method(@api_instance, name)
end

Then('the request uses {string} compression') do |compression|
  next unless test_server_enabled?

  result = test_server_request(
    :get,
    "/__openapi_transformer__/sessions/#{@test_server_session}/last-request"
  )
  actual = result.fetch('request').fetch('headers')['content-encoding']
  raise "Expected Content-Encoding #{compression.inspect}, got #{actual.inspect}" unless actual == compression.downcase
end

Given('the client selects {string} compression') do |_compression|
  # The generated request plan passes the selected compression to the client call.
end

Given(/^new "([^"]+)" with version "([^"]+)" request$/) do |name, version|
  raise "split packages are base-only: #{name} with version #{version} has no package namespace"
end

When('the request is sent') do
  prepare_test_runner_request if test_runner_enabled?
  params = @api_method.parameters.select { |p| p[0] == :req }.map { |p| opts.delete(p[1]) }
  undo_builder = build_undo_for(@api_version, @api_method.name.to_s.chomp('_with_http_info'))  # fail early on missing undo method

  begin
    @response = @api_method.call(*params, opts)
  rescue api_error => e
    raise e if e.response_headers && e.response_headers['x-openapi-test-error']

    # If we have an exception, make a stub response object to use for assertions
    # Instead of finding the response class of the method, we use the fact that all
    # responses returned have the `1` element set to the response code
    begin
      @response = [JSON.parse(e.response_body, :symbolize_names => true), e.code, nil]
  rescue JSON::ParserError
    @response = [e.response_body, e.code, nil]
    end
  end

  if @response[1].between?(200, 299)  then
    @undo << undo_builder.call(@response[0], params) if undo_builder
  end

end

When('the request with pagination is sent') do
  prepare_test_runner_request if test_runner_enabled?
  method_name = @api_method.name.to_s.chomp('_with_http_info') + "_with_pagination"
  method = @api_instance.method(method_name.to_sym)
  params = method.parameters.select { |p| p[0] == :req }.map { |p| opts.delete(p[1]) }

  begin
    result = []
    method.call(*params, opts) { |item| result.append(item) }
    @response = [result, 200, nil]
  rescue api_error => e
    raise e if e.response_headers && e.response_headers['x-openapi-test-error']

    # If we have an exception, make a stub response object to use for assertions
    # Instead of finding the response class of the method, we use the fact that all
    # responses returned have the `1` element set to the response code
    begin
      @response = [JSON.parse(e.response_body, :symbolize_names => true), e.code, nil]
  rescue JSON::ParserError
    @response = [e.response_body, e.code, nil]
    end
  end
end

Then(/^the response "([^"]+)" is equal to (.*)$/) do |response_path, value|
  body = @response[0].respond_to?(:to_body) ? @response[0].to_body : @response[0]
  expect(body.lookup response_path).to eq JSON.parse(value.templated(fixtures), :symbolize_names => true)
end

Then(/^the response status is (\d+) (.*)$/) do |status, msg|
  expect(@response[1]).to eq status.to_i
end

Then(/the response "([^"]+)" is false/) do |response_path|
  expect(@response[0].lookup response_path).to be false
end

Then(/the response "([^"]+)" has field "([^"]+)"/) do |response_path, field|
  expect(@response[0].lookup response_path).to include(field.to_sym)
end

Then(/the response "([^"]+)" does not have field "([^"]+)"/) do |response_path, field|
  expect(@response[0].lookup response_path).to_not include(field.to_sym)
end

Then(/^the response "([^"]+)" has the same value as "(.*)"$/) do |response_path, fixture_path|
  expect(@response[0].lookup response_path).to eq fixtures.lookup(fixture_path)
end

Then(/^the response "([^"]+)" has length ([0-9]+)$/) do |response_path, fixture_length|
  expect((@response[0].lookup response_path).length).to eq fixture_length.to_i
end

Then(/^the response has ([0-9]+) items/) do |fixture_length|
  expect(@response[0].length).to eq fixture_length.to_i
end

Then(/^the response "([^"]+)" has item with field "([^"]+)" with value (.*)$/) do |response_path, key_path, value|
  response_list = @response[0].lookup response_path
  expect(response_list.find { |item|
    begin
      item.lookup(key_path) == JSON.parse(value.templated(fixtures), :symbolize_names => true)
    rescue
      false
    end
  }).to_not be_nil
end

Then(/^the response "([^"]+)" array contains value (.*)$/) do |response_path, value|
  body = @response[0].respond_to?(:to_body) ? @response[0].to_body : @response[0]
  expect(body.lookup response_path).to include(JSON.parse(value.templated(fixtures), :symbolize_names => true))
end

features_root = File.expand_path('..', __dir__)
Dir.glob(File.join(features_root, "v*", 'given.json')).each do |f|
  m = File.expand_path(f).match /features\/v(?<version>\d+)\/.*/
  version = m[:version]
  JSON.parse(File.read(f)).map do |settings|
    Given(settings['step']) do
      build_given(version, settings)
    end
  end
end
