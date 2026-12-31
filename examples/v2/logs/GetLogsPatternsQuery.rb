# Get a logs patterns query returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.get_logs_patterns_query".to_sym] = true
end
api_instance = DatadogAPIClient::V2::LogsAPI.new
p api_instance.get_logs_patterns_query("request_id")
