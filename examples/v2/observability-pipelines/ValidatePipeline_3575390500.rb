# Validate a metrics pipeline with Datadog Metrics destination routes returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
end
api_instance = DatadogAPIClient::V2::ObservabilityPipelinesAPI.new

body = DatadogAPIClient::V2::ObservabilityPipelineSpec.new({
  data: DatadogAPIClient::V2::ObservabilityPipelineSpecData.new({
    attributes: DatadogAPIClient::V2::ObservabilityPipelineDataAttributes.new({
      config: DatadogAPIClient::V2::ObservabilityPipelineConfig.new({
        pipeline_type: DatadogAPIClient::V2::ObservabilityPipelineConfigPipelineType::METRICS,
        destinations: [
          DatadogAPIClient::V2::ObservabilityPipelineDatadogMetricsDestination.new({
            id: "datadog-metrics-destination",
            inputs: [
              "my-processor-group",
            ],
            type: DatadogAPIClient::V2::ObservabilityPipelineDatadogMetricsDestinationType::DATADOG_METRICS,
            routes: [
              DatadogAPIClient::V2::ObservabilityPipelineDatadogMetricsDestinationRoute.new({
                route_id: "datadog-metrics-route-us1",
                name: "Production metrics",
                include: "name:checkout.*",
                site: "us1",
                api_key_key: "API_KEY_IDENTIFIER",
              }),
              DatadogAPIClient::V2::ObservabilityPipelineDatadogMetricsDestinationRoute.new({
                route_id: "datadog-metrics-route-eu",
                include: "name:payments.*",
                site: "eu",
                api_key_key: "EU_API_KEY_IDENTIFIER",
              }),
            ],
          }),
        ],
        processor_groups: [
          DatadogAPIClient::V2::ObservabilityPipelineConfigProcessorGroup.new({
            enabled: true,
            id: "my-processor-group",
            include: "*",
            inputs: [
              "datadog-agent-source",
            ],
            processors: [
              DatadogAPIClient::V2::ObservabilityPipelineFilterProcessor.new({
                enabled: true,
                id: "filter-processor",
                include: "*",
                type: DatadogAPIClient::V2::ObservabilityPipelineFilterProcessorType::FILTER,
              }),
            ],
          }),
        ],
        sources: [
          DatadogAPIClient::V2::ObservabilityPipelineDatadogAgentSource.new({
            id: "datadog-agent-source",
            type: DatadogAPIClient::V2::ObservabilityPipelineDatadogAgentSourceType::DATADOG_AGENT,
          }),
        ],
      }),
      name: "Metrics Pipeline with Datadog Metrics Routes",
    }),
    type: "pipelines",
  }),
})
p api_instance.validate_pipeline(body)
