# Get a telemetry quota returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.get_telemetry_quota".to_sym] = true
end
api_instance = DatadogAPIClient::V2::GovernanceConsoleAPI.new

# there is a valid "telemetry_quota" in the system
TELEMETRY_QUOTA_DATA_ID = ENV["TELEMETRY_QUOTA_DATA_ID"]
p api_instance.get_telemetry_quota(TELEMETRY_QUOTA_DATA_ID)
