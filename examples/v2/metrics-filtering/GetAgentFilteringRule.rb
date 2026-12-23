# Get an Agent filtering rule returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.get_agent_filtering_rule".to_sym] = true
end
api_instance = DatadogAPIClient::V2::MetricsFilteringAPI.new
p api_instance.get_agent_filtering_rule("id")
