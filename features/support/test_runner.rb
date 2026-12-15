require 'json'
require 'net/http'
require 'tmpdir'
require 'uri'

require_relative 'templating'

GENERATED_TEST_ROOT = File.expand_path('../../generated-test', __dir__)
GENERATED_TEST_SERVER = File.join(GENERATED_TEST_ROOT, 'test-server')
GENERATED_TEST_PORT = ENV.fetch('DD_TEST_SERVER_PORT', '18081')
GENERATED_TESTS_ENABLED = ENV.fetch('DD_USE_GENERATED_TESTS', 'false').casecmp('true').zero?
GENERATED_TEST_RUNNER_BANNER = '=== Using Generated Test Runner ==='

if GENERATED_TESTS_ENABLED && ENV.fetch('RECORD', 'false') == 'false' && File.executable?(GENERATED_TEST_SERVER)
  ENV['DD_TEST_RUNNER_DATA'] ||= File.join(GENERATED_TEST_ROOT, 'test-runner-data')
  ENV['DD_TEST_SERVER_URL'] ||= "http://127.0.0.1:#{GENERATED_TEST_PORT}"
end

module GeneratedTestServer
  def self.enabled?
    GENERATED_TESTS_ENABLED && !ENV['DD_TEST_SERVER_URL'].nil?
  end

  def self.start
    return unless GENERATED_TESTS_ENABLED && ENV['DD_TEST_SERVER_URL'] && File.executable?(GENERATED_TEST_SERVER)
    return if @pid

    log_path = ENV.fetch('DD_TEST_SERVER_LOG', File.join(Dir.tmpdir, 'datadog-ruby-test-server.log'))
    @log = File.open(log_path, 'w')
    @pid = Process.spawn(
      GENERATED_TEST_SERVER,
      '--port',
      GENERATED_TEST_PORT,
      out: @log,
      err: @log
    )

    health = URI.join(ENV.fetch('DD_TEST_SERVER_URL') + '/', '__openapi_transformer__/health')
    50.times do
      begin
        return if Net::HTTP.get_response(health).is_a?(Net::HTTPSuccess)
      rescue Errno::ECONNREFUSED, Errno::ECONNRESET
        # The generated server is still starting.
      end
      break unless Process.waitpid(@pid, Process::WNOHANG).nil?
      sleep 0.1
    end
    raise "Generated test server failed to start; see #{log_path}"
  rescue Exception
    stop
    raise
  end

  def self.stop
    return unless @pid

    Process.kill('TERM', @pid)
    Process.wait(@pid)
  rescue Errno::ESRCH, Errno::ECHILD
    nil
  ensure
    @pid = nil
    @log&.close
    @log = nil
  end
end

module TestRunnerWorld
  def test_runner_enabled?
    GENERATED_TESTS_ENABLED && !ENV['DD_TEST_RUNNER_DATA'].nil?
  end

  def test_server_enabled?
    GENERATED_TESTS_ENABLED && !ENV['DD_TEST_SERVER_URL'].nil?
  end

  def test_runner_plan
    return @test_runner_plan if @test_runner_plan

    root = File.expand_path(ENV.fetch('DD_TEST_RUNNER_DATA'))
    manifest = JSON.parse(File.read(File.join(root, 'manifest.json')))
    item = manifest.fetch('scenarios').find do |candidate|
      candidate['version'] == "v#{@api_version}" &&
        candidate['feature'] == test_feature_name &&
        candidate['scenario'] == @scenario.name
    end
    raise "Generated request plan not found for v#{@api_version}/#{test_feature_name}/#{@scenario.name}" unless item

    @test_runner_plan = JSON.parse(File.read(File.join(root, item.fetch('file'))))
  end

  def prepare_test_runner_request
    plan = test_runner_plan
    @operation_id = plan.fetch('operation_id')
    @api_instance = package_api(@api_version, @api_name, @operation_id, api_client)
    @api_method = generated_operation_method(@api_instance, @operation_id)
    request = plan.fetch('request')

    if request['body']
      value = materialize_test_value(request['body'].fetch('value'))
      value = JSON.parse(JSON.generate(value), :symbolize_names => true)
      opts[:body] = model_builder('body', value, request['body']['schema'])
    end

    if request['selected_compression']
      name = scenario_parameter_name('Content-Encoding')
      opts[name.to_sym] = request['selected_compression']
    end

    request.fetch('parameters').each do |parameter|
      source = parameter.fetch('source')
      value = if source.fetch('type') == 'fixture'
        fixtures.lookup(source.fetch('path'))
      else
        materialize_test_value(source.fetch('value'))
      end
      name = parameter.fetch('name')
      ruby_name = scenario_parameter_name(name)
      opts[ruby_name.to_sym] = model_builder(ruby_name, value, parameter['schema'])
    end
  end

  def materialize_test_value(value)
    if value.is_a?(Hash) && value.keys == ['$openapi_transformer_template']
      return JSON.parse(value.fetch('$openapi_transformer_template').templated(fixtures))
    end
    if value.is_a?(Hash)
      return value.transform_values { |item| materialize_test_value(item) }
    end
    if value.is_a?(Array)
      return value.map { |item| materialize_test_value(item) }
    end
    return value.templated(fixtures) if value.is_a?(String)

    value
  end

  def test_runner_model(schema)
    if schema && schema['type'] == 'array'
      return "Array<#{test_runner_model(schema.fetch('items'))}>"
    end
    # Primitive aliases (e.g. a `type: string, format: uuid` schema) have a ref but no generated model.
    if schema && schema['ref'] && Object.const_get(@api_namespace).const_defined?(schema['ref'], false)
      return schema['ref']
    end

    case schema && schema['type']
    when 'string'
      return 'Date' if schema['format'] == 'date'
      return 'Time' if schema['format'] == 'date-time'
      'String'
    when 'integer'
      'Integer'
    when 'number'
      'Float'
    when 'boolean'
      'Boolean'
    when 'object'
      'Object'
    else
      'Object'
    end
  end

  def start_test_server_session
    response = test_server_request(
      :post,
      '/__openapi_transformer__/sessions',
      {
        version: "v#{@api_version}",
        feature: test_feature_name,
        scenario: @scenario.name,
      }
    )
    @test_server_session = response.fetch('session')
    Time.parse(response.fetch('frozen_at'))
  end

  def stop_test_server_session
    return unless @test_server_session

    test_server_request(:post, "/__openapi_transformer__/sessions/#{@test_server_session}/stop")
  ensure
    @test_server_session = nil
  end

  def add_test_server_session(client)
    if @test_server_session
      client.default_headers['x-openapi-test-session'] = @test_server_session
    end
    client
  end

  def test_feature_name
    @test_feature_name ||= File.foreach(@scenario.location.file) do |line|
      match = line.match(/^\s*Feature:\s*(.+?)\s*$/)
      break match[1] if match
    end
  end

  def test_server_request(method, path, payload = nil)
    uri = URI.join(ENV.fetch('DD_TEST_SERVER_URL') + '/', path.delete_prefix('/'))
    request_class = method == :post ? Net::HTTP::Post : Net::HTTP::Get
    request = request_class.new(uri)
    if payload
      request['content-type'] = 'application/json'
      request.body = JSON.generate(payload)
    end
    response = Net::HTTP.start(uri.host, uri.port, :use_ssl => uri.scheme == 'https') do |http|
      http.request(request)
    end
    unless response.is_a?(Net::HTTPSuccess)
      raise "Test server #{method.upcase} #{path} failed (#{response.code}): #{response.body}"
    end
    response.body.nil? || response.body.empty? ? {} : JSON.parse(response.body)
  end
end

World(TestRunnerWorld)

module TestRunnerRequestNormalization
  def call_api(http_method, path, opts = {})
    headers = opts.fetch(:header_params, {})
    if GENERATED_TESTS_ENABLED && ENV['DD_TEST_SERVER_URL'] &&
        opts[:body].nil? &&
        opts.fetch(:form_params, {}).empty? &&
        !headers.key?('Content-Type')
      headers['Content-Type'] = ''
    end
    super
  end
end

DatadogAPIClient::Core::APIClient.prepend(TestRunnerRequestNormalization)
