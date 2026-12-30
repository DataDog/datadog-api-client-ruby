# Update an existing scorecard rule returns "Rule updated successfully" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
end
api_instance = DatadogAPIClient::V2::ScorecardsAPI.new

body = DatadogAPIClient::V2::UpdateRuleRequest.new({
  data: DatadogAPIClient::V2::UpdateRuleRequestData.new({
    type: DatadogAPIClient::V2::RuleType::RULE,
    attributes: DatadogAPIClient::V2::RuleAttributesRequest.new({
      name: "Team Defined",
      enabled: true,
      scorecard_id: "q8MQxk8TCqrHnWkp",
      scorecard_name: "Deployments automated via Deployment Trains",
      level: 2,
      policy_scope: DatadogAPIClient::V2::ScorecardPolicyScope.new({
        scopes: [
          DatadogAPIClient::V2::ScorecardPolicyScopeEntry.new({
            kind: "service",
            query: "team:my-team",
          }),
        ],
      }),
      policy_type: DatadogAPIClient::V2::RulePolicyType::DDSQL,
      policy_definition: "SELECT 'service' AS entity_kind, service.name AS entity_key, CASE WHEN service.name IN (SELECT service_name FROM dd.service_deployments) THEN 'pass' ELSE 'fail' END AS state FROM dd.services AS service WHERE service.is_archived = FALSE",
    }),
  }),
})
p api_instance.update_scorecard_rule("rule_id", body)
