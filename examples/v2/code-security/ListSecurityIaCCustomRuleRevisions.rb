# List the revisions of an IaC custom rule returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.list_security_ia_c_custom_rule_revisions".to_sym] = true
end
api_instance = DatadogAPIClient::V2::CodeSecurityAPI.new
p api_instance.list_security_ia_c_custom_rule_revisions("rule_id")
