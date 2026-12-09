# Get the Error Tracking ingestion summary returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.get_error_tracking_ingestion_summary".to_sym] = true
end
api_instance = DatadogAPIClient::V2::ErrorTrackingAPI.new
p api_instance.get_error_tracking_ingestion_summary(1636625471000, 1636629071000)
