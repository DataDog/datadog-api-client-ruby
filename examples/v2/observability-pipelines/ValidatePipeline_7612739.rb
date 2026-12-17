# Validate an observability pipeline with Splunk TCP source client_identity allowlist file returns "OK" response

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
              "splunk-tcp-source",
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
          DatadogAPIClient::V2::ObservabilityPipelineSplunkTcpSource.new({
            id: "splunk-tcp-source",
            type: DatadogAPIClient::V2::ObservabilityPipelineSplunkTcpSourceType::SPLUNK_TCP,
            tls: DatadogAPIClient::V2::ObservabilityPipelineMtlsServerTlsWithClientIdentity.new({
              crt_file: "/path/to/cert.crt",
              ca_file: "/path/to/ca.crt",
              key_file: "/path/to/key.key",
              verify_certificate: true,
              client_identity: DatadogAPIClient::V2::ObservabilityPipelineClientIdentityWithAllowlistFile.new({
                mode: DatadogAPIClient::V2::ObservabilityPipelineClientIdentityMode::AUDIT,
                allowlist_file: "client-allowlist.yaml",
              }),
            }),
          }),
        ],
      }),
      name: "Pipeline with Splunk TCP client identity",
    }),
    type: "pipelines",
  }),
})
p api_instance.validate_pipeline(body)
