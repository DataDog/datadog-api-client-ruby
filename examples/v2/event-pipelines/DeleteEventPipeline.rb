# Delete an event pipeline returns "No Content" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.delete_event_pipeline".to_sym] = true
end
api_instance = DatadogAPIClient::V2::EventPipelinesAPI.new

# there is a valid "event_pipeline" in the system
EVENT_PIPELINE_DATA_ID = ENV["EVENT_PIPELINE_DATA_ID"]
api_instance.delete_event_pipeline(EVENT_PIPELINE_DATA_ID)
