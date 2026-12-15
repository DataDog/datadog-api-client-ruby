# Update an event pipeline returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.update_event_pipeline".to_sym] = true
end
api_instance = DatadogAPIClient::V2::EventPipelinesAPI.new

# there is a valid "event_pipeline" in the system
EVENT_PIPELINE_DATA_ID = ENV["EVENT_PIPELINE_DATA_ID"]

body = DatadogAPIClient::V2::EventPipelineUpdateRequest.new({
  data: DatadogAPIClient::V2::EventPipelineUpdateData.new({
    id: EVENT_PIPELINE_DATA_ID,
    type: DatadogAPIClient::V2::EventPipelineType::EVENT_PIPELINE,
    attributes: DatadogAPIClient::V2::EventPipelineUpdateAttributes.new({
      name: "Example-Event-Pipeline-updated",
      is_enabled: false,
      filter: DatadogAPIClient::V2::EventPipelineFilter.new({
        query: "source:datadog-api-client-test",
      }),
      processors: [
        DatadogAPIClient::V2::EventPipelineStatusRemapper.new({
          type: DatadogAPIClient::V2::EventPipelineStatusRemapperType::STATUS_REMAPPER,
          name: "Remap status",
          is_enabled: true,
          sources: [
            "state",
          ],
        }),
      ],
    }),
  }),
})
p api_instance.update_event_pipeline(EVENT_PIPELINE_DATA_ID, body)
