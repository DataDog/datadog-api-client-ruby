# Archive a saved filter returns "No Content" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
end
api_instance = DatadogAPIClient::V2::FeatureFlagsAPI.new
api_instance.archive_saved_filter("cfda2394-258d-4623-b43b-6fe625445294")
