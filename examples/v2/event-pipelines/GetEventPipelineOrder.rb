# Get the event pipeline order returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.get_event_pipeline_order".to_sym] = true
end
api_instance = DatadogAPIClient::V2::EventPipelinesAPI.new
p api_instance.get_event_pipeline_order()
