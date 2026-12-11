# Create a pipeline preserves opaque UI metadata

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
end
api_instance = DatadogAPIClient::V2::ObservabilityPipelinesAPI.new

body = DatadogAPIClient::V2::ObservabilityPipelineSpec.new({
  data: DatadogAPIClient::V2::ObservabilityPipelineSpecData.new({
    type: "pipelines",
    attributes: DatadogAPIClient::V2::ObservabilityPipelineDataAttributes.new({
      name: "UI metadata Example-Observability-Pipeline",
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
        ui_metadata: "eyJzaGFyZWRQcm9jZXNzb3JHcm91cElkIjoiZ3JvdXAtMSIsInByZXByb2Nlc3Nvckdyb3VwSWRzIjpbXX0=",
      }),
    }),
  }),
})
p api_instance.create_pipeline(body)
