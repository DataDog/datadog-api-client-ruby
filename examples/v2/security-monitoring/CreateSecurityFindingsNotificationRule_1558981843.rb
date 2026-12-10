# Create a findings notification rule with dynamic routing returns "Successfully created the notification rule" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.create_security_findings_notification_rule".to_sym] = true
end
api_instance = DatadogAPIClient::V2::SecurityMonitoringAPI.new

body = DatadogAPIClient::V2::CreateFindingNotificationRuleRequest.new({
  data: DatadogAPIClient::V2::CreateFindingNotificationRuleData.new({
    attributes: DatadogAPIClient::V2::CreateFindingNotificationRuleAttributes.new({
      aggregation: DatadogAPIClient::V2::FindingNotificationRuleAggregation.new({
        window: 0,
      }),
      enabled: true,
      name: "Example-Security-Monitoring",
      routing: DatadogAPIClient::V2::FindingNotificationRuleDynamicRouting.new({
        fallback: "@slack-fallback",
        mode: DatadogAPIClient::V2::FindingNotificationRuleRoutingMode::DYNAMIC,
      }),
      rule: DatadogAPIClient::V2::FindingNotificationRuleScope.new({
        finding_types: [
          DatadogAPIClient::V2::FindingNotificationRuleFindingType::STATIC_CODE_VULNERABILITY,
        ],
        query: "@risk.has_exploit_available:true @severity:critical",
      }),
    }),
    type: DatadogAPIClient::V2::FindingNotificationRuleType::NOTIFICATION_RULES,
  }),
})
p api_instance.create_security_findings_notification_rule(body)
