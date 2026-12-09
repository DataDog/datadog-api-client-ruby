# List Error Tracking skip reasons returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.list_error_tracking_skip_reasons".to_sym] = true
end
api_instance = DatadogAPIClient::V2::ErrorTrackingAPI.new
p api_instance.list_error_tracking_skip_reasons()
