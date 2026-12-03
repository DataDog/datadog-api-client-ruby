# Get an IaC custom rule returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.get_security_ia_c_custom_rule".to_sym] = true
end
api_instance = DatadogAPIClient::V2::CodeSecurityAPI.new
p api_instance.get_security_ia_c_custom_rule("rule_id")
