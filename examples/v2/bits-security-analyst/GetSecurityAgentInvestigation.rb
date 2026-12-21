# Get a Bits Security Analyst investigation returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
end
api_instance = DatadogAPIClient::V2::BitsSecurityAnalystAPI.new
p api_instance.get_security_agent_investigation("investigation_id")
