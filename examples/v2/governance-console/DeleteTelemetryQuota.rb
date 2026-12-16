# Delete a telemetry quota returns "No Content" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.delete_telemetry_quota".to_sym] = true
end
api_instance = DatadogAPIClient::V2::GovernanceConsoleAPI.new

# there is a valid "telemetry_quota" in the system
TELEMETRY_QUOTA_DATA_ID = ENV["TELEMETRY_QUOTA_DATA_ID"]
api_instance.delete_telemetry_quota(TELEMETRY_QUOTA_DATA_ID)
