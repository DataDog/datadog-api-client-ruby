# Validate an observability pipeline with database source mssql engine returns "OK" response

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
              "database-source",
            ],
            processors: [
              DatadogAPIClient::V2::ObservabilityPipelineFilterProcessor.new({
                enabled: true,
                id: "filter-processor",
                include: "service:my-service",
                type: DatadogAPIClient::V2::ObservabilityPipelineFilterProcessorType::FILTER,
              }),
            ],
          }),
        ],
        sources: [
          DatadogAPIClient::V2::ObservabilityPipelineDatabaseSource.new({
            id: "database-source",
            type: DatadogAPIClient::V2::ObservabilityPipelineDatabaseSourceType::DATABASE,
            engine: DatadogAPIClient::V2::ObservabilityPipelineDatabaseSourceEngine.new({
              type: DatadogAPIClient::V2::ObservabilityPipelineDatabaseSourceEngineType::MSSQL,
              connection_string_key: "SOURCE_DATABASE_CONNECTION_STRING",
              auth: DatadogAPIClient::V2::ObservabilityPipelineDatabaseSourceEngineAuth.new({
                strategy: DatadogAPIClient::V2::ObservabilityPipelineDatabaseSourceEngineAuthStrategy::ENTRA_ID,
                credential: DatadogAPIClient::V2::ObservabilityPipelineAzureDataExplorerDestinationAuthManagedIdentity.new({
                  azure_credential_kind: DatadogAPIClient::V2::ObservabilityPipelineAzureDataExplorerDestinationAuthManagedIdentityKind::MANAGED_IDENTITY,
                }),
              }),
            }),
            queries: [
              DatadogAPIClient::V2::ObservabilityPipelineDatabaseSourceQuery.new({
                name: "recent-orders",
                file_path: "queries/recent_orders.sql",
                execution: DatadogAPIClient::V2::ObservabilityPipelineDatabaseSourceQueryExecution.new({
                  mode: DatadogAPIClient::V2::ObservabilityPipelineDatabaseSourceQueryExecutionMode::BATCH,
                }),
                schedule: "0 2 * * *",
              }),
            ],
          }),
        ],
      }),
      name: "Pipeline with Database Source MSSQL",
    }),
    type: "pipelines",
  }),
})
p api_instance.validate_pipeline(body)
