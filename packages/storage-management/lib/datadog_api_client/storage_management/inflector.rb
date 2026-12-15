require 'zeitwerk'

module DatadogAPIClient::StorageManagement
  class StorageManagementInflector < Zeitwerk::Inflector
    def camelize(basename, abspath)
      model_name = "#{abspath.match(%r{datadog_api_client/storage_management/(v[0-9])/})&.captures&.first}.#{basename}"
      overrides[model_name] || basename.split('_').each(&:capitalize!).join
    end

    def overrides
      @overrides ||= {
        # Models
          "v2.api_error_response" => "APIErrorResponse",
          "v2.cloud_inventory_cloud_provider_id" => "CloudInventoryCloudProviderId",
          "v2.cloud_inventory_cloud_provider_request_type" => "CloudInventoryCloudProviderRequestType",
          "v2.cloud_inventory_sync_config_attributes" => "CloudInventorySyncConfigAttributes",
          "v2.cloud_inventory_sync_config_aws_request_attributes" => "CloudInventorySyncConfigAWSRequestAttributes",
          "v2.cloud_inventory_sync_config_azure_request_attributes" => "CloudInventorySyncConfigAzureRequestAttributes",
          "v2.cloud_inventory_sync_config_gcp_request_attributes" => "CloudInventorySyncConfigGCPRequestAttributes",
          "v2.cloud_inventory_sync_config_resource_type" => "CloudInventorySyncConfigResourceType",
          "v2.cloud_inventory_sync_config_response" => "CloudInventorySyncConfigResponse",
          "v2.cloud_inventory_sync_config_response_data" => "CloudInventorySyncConfigResponseData",
          "v2.jsonapi_error_item" => "JSONAPIErrorItem",
          "v2.jsonapi_error_item_source" => "JSONAPIErrorItemSource",
          "v2.jsonapi_error_response" => "JSONAPIErrorResponse",
          "v2.upsert_cloud_inventory_sync_config_request" => "UpsertCloudInventorySyncConfigRequest",
          "v2.upsert_cloud_inventory_sync_config_request_attributes" => "UpsertCloudInventorySyncConfigRequestAttributes",
          "v2.upsert_cloud_inventory_sync_config_request_data" => "UpsertCloudInventorySyncConfigRequestData",
        # APIs
        "v2.storage_management_api" => "StorageManagementAPI"
        }
    end
  end
end