# Create an automation rule with integration template routing returns "Created" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
end
api_instance = DatadogAPIClient::V2::CaseManagementAPI.new

body = DatadogAPIClient::V2::AutomationRuleCreateRequest.new({
  data: DatadogAPIClient::V2::AutomationRuleCreate.new({
    attributes: DatadogAPIClient::V2::AutomationRuleCreateAttributes.new({
      action: DatadogAPIClient::V2::AutomationRuleAction.new({
        data: DatadogAPIClient::V2::AutomationRuleActionData.new({
          template_id: "8c6a4d6e-3f2b-4c1a-9e7d-2b5f0a1c9d84",
        }),
        type: DatadogAPIClient::V2::AutomationRuleActionType::ROUTE_TO_INTEGRATION,
      }),
      name: "Route critical work items to Jira",
      query: "priority:P1",
      state: DatadogAPIClient::V2::CaseAutomationRuleState::ENABLED,
      trigger: DatadogAPIClient::V2::AutomationRuleTrigger.new({
        data: DatadogAPIClient::V2::AutomationRuleTriggerData.new({}),
        type: DatadogAPIClient::V2::AutomationRuleTriggerType::CASE_UPDATED,
      }),
    }),
    type: DatadogAPIClient::V2::CaseAutomationRuleResourceType::RULE,
  }),
})
p api_instance.create_case_automation_rule("project_id", body)
