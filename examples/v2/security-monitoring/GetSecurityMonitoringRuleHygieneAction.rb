# Get a rule's hygiene action returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
end
api_instance = DatadogAPIClient::V2::SecurityMonitoringAPI.new

# there is a valid "rule_health" in the system
RULE_HEALTH_ATTRIBUTES_RULEID = ENV["RULE_HEALTH_ATTRIBUTES_RULEID"]
p api_instance.get_security_monitoring_rule_hygiene_action(RULE_HEALTH_ATTRIBUTES_RULEID)
