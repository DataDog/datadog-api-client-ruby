# Remove a team owner from an issue returns "No Content" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.add_error_tracking_issue_team_owner".to_sym] = true
  config.unstable_operations["v2.remove_error_tracking_issue_team_owner".to_sym] = true
end
api_instance = DatadogAPIClient::V2::ErrorTrackingAPI.new

# there is a valid "issue" in the system
ISSUE_ID = ENV["ISSUE_ID"]

# there is a valid "dd_team" in the system
DD_TEAM_DATA_ID = ENV["DD_TEAM_DATA_ID"]
api_instance.remove_error_tracking_issue_team_owner(ISSUE_ID, DD_TEAM_DATA_ID)
