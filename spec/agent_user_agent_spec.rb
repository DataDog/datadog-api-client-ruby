# frozen_string_literal: true

require 'spec_helper'
require 'open3'

RSpec.describe 'Claude Code User-Agent' do
  it 'identifies Claude Code on an API request' do
    # The SDK initializes its user agent when loaded, so start a fresh Ruby process.
    script = <<~'RUBY'
      require 'datadog_api_client'
      require 'webmock'

      include WebMock::API
      WebMock.enable!
      WebMock.disable_net_connect!
      request = stub_request(:get, 'https://agent-identification.test/api/v1/validate')
                .with(headers: { 'User-Agent' => /; ai-agent claude-code\)\z/ })
                .to_return(body: '{"valid":true}', headers: { 'Content-Type' => 'application/json' })

      config = DatadogAPIClient::Configuration.new
      config.server_index = 1
      config.server_variables[:name] = 'agent-identification.test'
      config.api_key = 'test-key'
      client = DatadogAPIClient::APIClient.new(config)
      response = DatadogAPIClient::V1::AuthenticationAPI.new(client).validate
      assert_requested(request)
      abort 'Expected a valid API key response' unless response.valid
    RUBY

    lib = File.expand_path('../lib', __dir__)
    output, status = Open3.capture2e({ 'CLAUDECODE' => '1' }, RbConfig.ruby, '-I', lib, '-e', script)
    expect(status.success?).to be(true), output
  end
end
