# List Bits Security Analyst detection rules returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
end
api_instance = DatadogAPIClient::V2::BitsSecurityAnalystAPI.new
opts = {
  page_size: 1,
}
p api_instance.list_security_agent_detection_rules(opts)
