# Delete a Server filtering rule returns "No Content" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.delete_server_filtering_rule".to_sym] = true
end
api_instance = DatadogAPIClient::V2::MetricsFilteringAPI.new
api_instance.delete_server_filtering_rule("id")
