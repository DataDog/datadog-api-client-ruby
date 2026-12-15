# Add a team owner to an issue returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.add_error_tracking_issue_team_owner".to_sym] = true
end
api_instance = DatadogAPIClient::V2::ErrorTrackingAPI.new

# there is a valid "issue" in the system
ISSUE_ID = ENV["ISSUE_ID"]

# there is a valid "dd_team" in the system
DD_TEAM_DATA_ID = ENV["DD_TEAM_DATA_ID"]

body = DatadogAPIClient::V2::IssueAddTeamOwnerRequest.new({
  data: DatadogAPIClient::V2::IssueAddTeamOwnerRequestData.new({
    id: DD_TEAM_DATA_ID,
    type: DatadogAPIClient::V2::IssueTeamType::TEAM,
  }),
})
p api_instance.add_error_tracking_issue_team_owner(ISSUE_ID, body)
