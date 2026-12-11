# Create an event pipeline returns "Created" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.create_event_pipeline".to_sym] = true
end
api_instance = DatadogAPIClient::V2::EventPipelinesAPI.new

body = DatadogAPIClient::V2::EventPipelineCreateRequest.new({
  data: DatadogAPIClient::V2::EventPipelineCreateData.new({
    type: DatadogAPIClient::V2::EventPipelineType::EVENT_PIPELINE,
    attributes: DatadogAPIClient::V2::EventPipelineCreateAttributes.new({
      name: "Example-Event-Pipeline",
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
p api_instance.create_event_pipeline(body)
