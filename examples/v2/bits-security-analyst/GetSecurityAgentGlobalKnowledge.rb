# Get the global knowledge returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.get_security_agent_global_knowledge".to_sym] = true
  config.unstable_operations["v2.update_security_agent_global_knowledge".to_sym] = true
end
api_instance = DatadogAPIClient::V2::BitsSecurityAnalystAPI.new
p api_instance.get_security_agent_global_knowledge()
