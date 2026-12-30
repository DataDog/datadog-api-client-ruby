# Update a campaign returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
end
api_instance = DatadogAPIClient::V2::ScorecardsAPI.new

body = DatadogAPIClient::V2::UpdateCampaignRequest.new({
  data: DatadogAPIClient::V2::UpdateCampaignRequestData.new({
    type: DatadogAPIClient::V2::CampaignType::CAMPAIGN,
    attributes: DatadogAPIClient::V2::UpdateCampaignRequestAttributes.new({
      name: "Q1 Security Campaign",
      key: "q1-security-2024",
      description: "Campaign to improve security posture for Q1 2024.",
      guidance: "Please ensure all services pass the security requirements.",
      owner_id: "550e8400-e29b-41d4-a716-446655440000",
      entity_scope: "kind:service AND team:platform",
      policy_scope: DatadogAPIClient::V2::ScorecardPolicyScope.new({
        scopes: [
          DatadogAPIClient::V2::ScorecardPolicyScopeEntry.new({
            kind: "service",
            query: "team:my-team",
          }),
        ],
      }),
      priority: DatadogAPIClient::V2::CampaignPriority::HIGH,
      status: "in_progress",
      start_date: "2024-01-01T00:00:00Z",
      due_date: "2024-03-31T23:59:59Z",
      rule_ids: [
        "q8MQxk8TCqrHnWkx",
        "r9NRyl9UDrsIoXly",
      ],
    }),
  }),
})
p api_instance.update_scorecard_campaign("c10ODp0VCrrIpXmz", body)
