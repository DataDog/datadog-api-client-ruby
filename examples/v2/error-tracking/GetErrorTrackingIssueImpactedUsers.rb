# Get the users affected by an issue returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.get_error_tracking_issue_impacted_users".to_sym] = true
end
api_instance = DatadogAPIClient::V2::ErrorTrackingAPI.new

# there is a valid "issue" in the system
ISSUE_ID = ENV["ISSUE_ID"]
opts = {
  filter_segment_names: [
    "Power Users",
  ],
  filter_segment_only: true,
}
p api_instance.get_error_tracking_issue_impacted_users(ISSUE_ID, 1635333071000, 1636629071000, opts)
