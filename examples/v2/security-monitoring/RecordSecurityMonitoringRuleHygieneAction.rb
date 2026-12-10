# Record a rule's hygiene action returns "Created" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
end
api_instance = DatadogAPIClient::V2::SecurityMonitoringAPI.new

body = DatadogAPIClient::V2::SecurityMonitoringRuleHygieneActionRequest.new({
  data: DatadogAPIClient::V2::SecurityMonitoringRuleHygieneActionRequestData.new({
    attributes: DatadogAPIClient::V2::SecurityMonitoringRuleHygieneActionRequestAttributes.new({
      action: DatadogAPIClient::V2::SecurityMonitoringRuleHygieneActionType::NO_ACTION,
      note: "Cleared by the API spec test suite.",
    }),
    type: DatadogAPIClient::V2::SecurityMonitoringRuleHygieneActionResourceType::RULE_HYGIENE_ACTION,
  }),
})
p api_instance.record_security_monitoring_rule_hygiene_action("def-000-ijp", body)
