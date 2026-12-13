# Update an item's parent folder returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.update_folder_item_parent".to_sym] = true
end
api_instance = DatadogAPIClient::V2::NotebookFoldersAPI.new

body = DatadogAPIClient::V2::FolderItemParentRequest.new({
  data: DatadogAPIClient::V2::FolderNullableResourceIdentifier.new({
    id: "44444444-4444-4444-8444-444444444444",
    type: DatadogAPIClient::V2::FolderType::FOLDERS,
  }),
})
p api_instance.update_folder_item_parent("notebook:1234", body)
