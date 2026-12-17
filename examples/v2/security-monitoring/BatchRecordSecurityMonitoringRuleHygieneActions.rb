# Record hygiene actions for a batch of rules returns "Created" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
end
api_instance = DatadogAPIClient::V2::SecurityMonitoringAPI.new

body = DatadogAPIClient::V2::SecurityMonitoringRuleHygieneActionBatchRequest.new({
  data: DatadogAPIClient::V2::SecurityMonitoringRuleHygieneActionBatchRequestData.new({
    attributes: DatadogAPIClient::V2::SecurityMonitoringRuleHygieneActionBatchRequestAttributes.new({
      actions: [
        DatadogAPIClient::V2::SecurityMonitoringRuleHygieneActionBatchItem.new({
          action: DatadogAPIClient::V2::SecurityMonitoringRuleHygieneActionType::NO_ACTION,
          note: "Cleared by the API spec test suite.",
          rule_id: "def-000-ijp",
        }),
      ],
    }),
    type: DatadogAPIClient::V2::SecurityMonitoringRuleHygieneActionBatchRequestType::BATCH_RULE_HYGIENE_ACTION_REQUEST,
  }),
})
p api_instance.batch_record_security_monitoring_rule_hygiene_actions(body)
