# Update a findings notification rule returns "Successfully updated the notification rule" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.update_security_findings_notification_rule".to_sym] = true
end
api_instance = DatadogAPIClient::V2::SecurityMonitoringAPI.new

# there is a valid "valid_finding_notification_rule" in the system
VALID_FINDING_NOTIFICATION_RULE_DATA_ID = ENV["VALID_FINDING_NOTIFICATION_RULE_DATA_ID"]

body = DatadogAPIClient::V2::UpdateFindingNotificationRuleRequest.new({
  data: DatadogAPIClient::V2::UpdateFindingNotificationRuleData.new({
    attributes: DatadogAPIClient::V2::UpdateFindingNotificationRuleAttributes.new({
      aggregation: DatadogAPIClient::V2::FindingNotificationRuleAggregation.new({
        window: 0,
      }),
      enabled: false,
      name: "Example-Security-Monitoring",
      routing: DatadogAPIClient::V2::FindingNotificationRuleManualRouting.new({
        mode: DatadogAPIClient::V2::FindingNotificationRuleRoutingMode::MANUAL,
        targets: [
          "@email@email.com",
        ],
      }),
      rule: DatadogAPIClient::V2::FindingNotificationRuleScope.new({
        finding_types: [
          DatadogAPIClient::V2::FindingNotificationRuleFindingType::MISCONFIGURATION,
        ],
        query: "env:staging",
      }),
    }),
    id: VALID_FINDING_NOTIFICATION_RULE_DATA_ID,
    type: DatadogAPIClient::V2::FindingNotificationRuleType::NOTIFICATION_RULES,
  }),
})
p api_instance.update_security_findings_notification_rule(VALID_FINDING_NOTIFICATION_RULE_DATA_ID, body)
