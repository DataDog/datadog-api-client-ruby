# Send a findings notification preview returns "Successfully sent the notification preview" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.send_security_findings_notification_preview".to_sym] = true
end
api_instance = DatadogAPIClient::V2::SecurityMonitoringAPI.new

body = DatadogAPIClient::V2::PreviewFindingNotificationRuleRequest.new({
  data: DatadogAPIClient::V2::PreviewFindingNotificationRuleData.new({
    attributes: DatadogAPIClient::V2::PreviewFindingNotificationRuleAttributes.new({
      aggregation: DatadogAPIClient::V2::FindingNotificationRuleAggregation.new({
        window: 86400000,
      }),
      name: "Rule 1",
      routing: DatadogAPIClient::V2::FindingNotificationRuleManualRouting.new({
        mode: DatadogAPIClient::V2::FindingNotificationRuleRoutingMode::MANUAL,
        targets: [
          "@slack-test",
        ],
      }),
      rule: DatadogAPIClient::V2::FindingNotificationRuleScope.new({
        finding_types: [
          DatadogAPIClient::V2::FindingNotificationRuleFindingType::MISCONFIGURATION,
        ],
        query: "@severity:critical env:prod",
      }),
    }),
    type: DatadogAPIClient::V2::FindingNotificationRuleType::NOTIFICATION_RULES,
  }),
})
p api_instance.send_security_findings_notification_preview(body)
