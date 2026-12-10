# Get a rule's health returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
end
api_instance = DatadogAPIClient::V2::SecurityMonitoringAPI.new

# there is a valid "rule_health" in the system
RULE_HEALTH_ATTRIBUTES_RULEID = ENV["RULE_HEALTH_ATTRIBUTES_RULEID"]
opts = {
  include_log_counts: true,
  include_field_gates: true,
}
p api_instance.get_security_monitoring_rule_health(RULE_HEALTH_ATTRIBUTES_RULEID, opts)
