# Update a pipeline preserves opaque UI metadata

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
end
api_instance = DatadogAPIClient::V2::ObservabilityPipelinesAPI.new

# there is a valid "pipeline_with_ui_metadata" in the system
PIPELINE_WITH_UI_METADATA_DATA_ATTRIBUTES_CONFIG_UI_METADATA = ENV["PIPELINE_WITH_UI_METADATA_DATA_ATTRIBUTES_CONFIG_UI_METADATA"]
PIPELINE_WITH_UI_METADATA_DATA_ID = ENV["PIPELINE_WITH_UI_METADATA_DATA_ID"]

body = DatadogAPIClient::V2::ObservabilityPipeline.new({
  data: DatadogAPIClient::V2::ObservabilityPipelineData.new({
    id: PIPELINE_WITH_UI_METADATA_DATA_ID,
    type: "pipelines",
    attributes: DatadogAPIClient::V2::ObservabilityPipelineDataAttributes.new({
      name: "Updated UI metadata Example-Observability-Pipeline",
      config: DatadogAPIClient::V2::ObservabilityPipelineConfig.new({
        sources: [
          DatadogAPIClient::V2::ObservabilityPipelineDatadogAgentSource.new({
            id: "source-1",
            type: DatadogAPIClient::V2::ObservabilityPipelineDatadogAgentSourceType::DATADOG_AGENT,
          }),
        ],
        processor_groups: [
          DatadogAPIClient::V2::ObservabilityPipelineConfigProcessorGroup.new({
            id: "group-1",
            inputs: [
              "source-1",
            ],
            enabled: true,
            include: "*",
            processors: [
              DatadogAPIClient::V2::ObservabilityPipelineFilterProcessor.new({
                id: "filter-1",
                type: DatadogAPIClient::V2::ObservabilityPipelineFilterProcessorType::FILTER,
                include: "*",
                enabled: true,
              }),
            ],
          }),
        ],
        destinations: [
          DatadogAPIClient::V2::ObservabilityPipelineDatadogLogsDestination.new({
            id: "destination-1",
            type: DatadogAPIClient::V2::ObservabilityPipelineDatadogLogsDestinationType::DATADOG_LOGS,
            inputs: [
              "group-1",
            ],
          }),
        ],
        ui_metadata: PIPELINE_WITH_UI_METADATA_DATA_ATTRIBUTES_CONFIG_UI_METADATA,
      }),
    }),
  }),
})
p api_instance.update_pipeline(PIPELINE_WITH_UI_METADATA_DATA_ID, body)
