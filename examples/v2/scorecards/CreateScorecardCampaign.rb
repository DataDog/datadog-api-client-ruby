# Create a new campaign returns "Created" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
end
api_instance = DatadogAPIClient::V2::ScorecardsAPI.new

# there is a valid "create_scorecard_rule" in the system
CREATE_SCORECARD_RULE_DATA_ID = ENV["CREATE_SCORECARD_RULE_DATA_ID"]

body = DatadogAPIClient::V2::CreateCampaignRequest.new({
  data: DatadogAPIClient::V2::CreateCampaignRequestData.new({
    attributes: DatadogAPIClient::V2::CreateCampaignRequestAttributes.new({
      name: "Example-Scorecard",
      key: "examplescorecard",
      owner_id: "550e8400-e29b-41d4-a716-446655440000",
      start_date: "2026-01-01T00:00:00Z",
      priority: DatadogAPIClient::V2::CampaignPriority::HIGH,
      policy_scope: DatadogAPIClient::V2::ScorecardPolicyScope.new({
        scopes: [
          DatadogAPIClient::V2::ScorecardPolicyScopeEntry.new({
            kind: "service",
            query: "*:*",
          }),
        ],
      }),
      rule_ids: [
        CREATE_SCORECARD_RULE_DATA_ID,
      ],
    }),
    type: DatadogAPIClient::V2::CampaignType::CAMPAIGN,
  }),
})
p api_instance.create_scorecard_campaign(body)
