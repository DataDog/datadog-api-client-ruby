# Validate an observability pipeline with Archive Search destinations returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
end
api_instance = DatadogAPIClient::V2::ObservabilityPipelinesAPI.new

body = DatadogAPIClient::V2::ObservabilityPipelineSpec.new({
  data: DatadogAPIClient::V2::ObservabilityPipelineSpecData.new({
    type: "pipelines",
    attributes: DatadogAPIClient::V2::ObservabilityPipelineDataAttributes.new({
      name: "Pipeline with Archive Search destinations",
      config: DatadogAPIClient::V2::ObservabilityPipelineConfig.new({
        pipeline_type: DatadogAPIClient::V2::ObservabilityPipelineConfigPipelineType::LOGS,
        sources: [
          DatadogAPIClient::V2::ObservabilityPipelineDatadogAgentSource.new({
            id: "logs-source",
            type: DatadogAPIClient::V2::ObservabilityPipelineDatadogAgentSourceType::DATADOG_AGENT,
          }),
        ],
        destinations: [
          DatadogAPIClient::V2::ObservabilityPipelineAmazonS3Destination.new({
            id: "amazon_s3-archive",
            inputs: [
              "logs-source",
            ],
            type: DatadogAPIClient::V2::ObservabilityPipelineAmazonS3DestinationType::AMAZON_S3,
            archive_search: DatadogAPIClient::V2::ObservabilityPipelineAmazonS3DestinationArchiveSearch.new({
              enabled: false,
              account_id: "123456789012",
              role_name: "",
              reconciled_archive_record_id: "test-archive-s3",
            }),
            bucket: "test-archive",
            region: "us-east-1",
            storage_class: DatadogAPIClient::V2::ObservabilityPipelineAmazonS3DestinationStorageClass::STANDARD,
            key_prefix: "logs/",
          }),
          DatadogAPIClient::V2::ObservabilityPipelineGoogleCloudStorageDestination.new({
            id: "google_cloud_storage-archive",
            inputs: [
              "logs-source",
            ],
            type: DatadogAPIClient::V2::ObservabilityPipelineGoogleCloudStorageDestinationType::GOOGLE_CLOUD_STORAGE,
            archive_search: DatadogAPIClient::V2::ObservabilityPipelineGoogleCloudStorageDestinationArchiveSearch.new({
              client_email: "test-archive@example.com",
              project_id: nil,
            }),
            bucket: "test-archive",
            storage_class: DatadogAPIClient::V2::ObservabilityPipelineGoogleCloudStorageDestinationStorageClass::STANDARD,
          }),
          DatadogAPIClient::V2::AzureStorageDestination.new({
            id: "azure_storage-archive",
            inputs: [
              "logs-source",
            ],
            type: DatadogAPIClient::V2::AzureStorageDestinationType::AZURE_STORAGE,
            archive_search: DatadogAPIClient::V2::AzureStorageDestinationArchiveSearch.new({
              enabled: true,
              tenant_id: "test-tenant",
              client_id: "test-client",
              storage_account: "teststorage",
            }),
            container_name: "test-archive",
          }),
        ],
      }),
    }),
  }),
})
p api_instance.validate_pipeline(body)
