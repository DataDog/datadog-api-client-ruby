# Validate an observability pipeline with HTTP server source headers returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
end
api_instance = DatadogAPIClient::V2::ObservabilityPipelinesAPI.new

body = DatadogAPIClient::V2::ObservabilityPipelineSpec.new({
  data: DatadogAPIClient::V2::ObservabilityPipelineSpecData.new({
    attributes: DatadogAPIClient::V2::ObservabilityPipelineDataAttributes.new({
      config: DatadogAPIClient::V2::ObservabilityPipelineConfig.new({
        destinations: [
          DatadogAPIClient::V2::ObservabilityPipelineDatadogLogsDestination.new({
            id: "datadog-logs-destination",
            inputs: [
              "my-processor-group",
            ],
            type: DatadogAPIClient::V2::ObservabilityPipelineDatadogLogsDestinationType::DATADOG_LOGS,
          }),
        ],
        processor_groups: [
          DatadogAPIClient::V2::ObservabilityPipelineConfigProcessorGroup.new({
            enabled: true,
            id: "my-processor-group",
            include: "service:my-service",
            inputs: [
              "http-server-source",
            ],
            processors: [
              DatadogAPIClient::V2::ObservabilityPipelineFilterProcessor.new({
                enabled: true,
                id: "filter-processor",
                include: "status:error",
                type: DatadogAPIClient::V2::ObservabilityPipelineFilterProcessorType::FILTER,
              }),
            ],
          }),
        ],
        sources: [
          DatadogAPIClient::V2::ObservabilityPipelineHttpServerSource.new({
            id: "http-server-source",
            type: DatadogAPIClient::V2::ObservabilityPipelineHttpServerSourceType::HTTP_SERVER,
            auth_strategy: DatadogAPIClient::V2::ObservabilityPipelineHttpServerSourceAuthStrategy::NONE,
            decoding: DatadogAPIClient::V2::ObservabilityPipelineDecoding::DECODE_JSON,
            headers: [
              "X-Tenant-Id",
              "X-Correlation-Id",
            ],
          }),
        ],
      }),
      name: "Pipeline with HTTP server request headers",
    }),
    type: "pipelines",
  }),
})
p api_instance.validate_pipeline(body)
