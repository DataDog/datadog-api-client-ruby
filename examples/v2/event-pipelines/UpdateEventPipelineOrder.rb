# Update the event pipeline order returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.update_event_pipeline_order".to_sym] = true
end
api_instance = DatadogAPIClient::V2::EventPipelinesAPI.new

# there is a valid "event_pipeline_order" in the system
EVENT_PIPELINE_ORDER_ATTRIBUTES_PIPELINE_IDS_0 = ENV["EVENT_PIPELINE_ORDER_ATTRIBUTES_PIPELINE_IDS_0"]

body = DatadogAPIClient::V2::EventPipelineOrderUpdateRequest.new({
  data: DatadogAPIClient::V2::EventPipelineOrderUpdateData.new({
    type: DatadogAPIClient::V2::EventPipelineOrderType::EVENT_PIPELINE_ORDER,
    attributes: DatadogAPIClient::V2::EventPipelineOrderAttributes.new({
      pipeline_ids: [
        EVENT_PIPELINE_ORDER_ATTRIBUTES_PIPELINE_IDS_0,
      ],
    }),
  }),
})
p api_instance.update_event_pipeline_order(body)
