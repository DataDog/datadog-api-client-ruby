# Delete a findings notification rule returns "Successfully deleted the notification rule" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.delete_security_findings_notification_rule".to_sym] = true
end
api_instance = DatadogAPIClient::V2::SecurityMonitoringAPI.new

# there is a valid "valid_finding_notification_rule" in the system
VALID_FINDING_NOTIFICATION_RULE_DATA_ID = ENV["VALID_FINDING_NOTIFICATION_RULE_DATA_ID"]
api_instance.delete_security_findings_notification_rule(VALID_FINDING_NOTIFICATION_RULE_DATA_ID)
