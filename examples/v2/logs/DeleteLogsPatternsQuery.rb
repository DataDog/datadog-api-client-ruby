# Cancel a logs patterns query returns "No Content" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.delete_logs_patterns_query".to_sym] = true
end
api_instance = DatadogAPIClient::V2::LogsAPI.new
api_instance.delete_logs_patterns_query("request_id")
