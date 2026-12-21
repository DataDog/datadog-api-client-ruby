# Update an item's parent folder returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.add_folder_items".to_sym] = true
  config.unstable_operations["v2.create_folder".to_sym] = true
  config.unstable_operations["v2.delete_folder".to_sym] = true
  config.unstable_operations["v2.update_folder_item_parent".to_sym] = true
end
api_instance = DatadogAPIClient::V2::NotebooksFoldersAPI.new

# there is a valid "destination_folder" in the system
DESTINATION_FOLDER_DATA_ID = ENV["DESTINATION_FOLDER_DATA_ID"]

# there is a valid "target_folder" in the system
TARGET_FOLDER_DATA_ID = ENV["TARGET_FOLDER_DATA_ID"]

body = DatadogAPIClient::V2::FolderItemParentRequest.new({
  data: DatadogAPIClient::V2::FolderNullableResourceIdentifier.new({
    type: DatadogAPIClient::V2::FolderType::FOLDERS,
    id: TARGET_FOLDER_DATA_ID,
  }),
})
p api_instance.update_folder_item_parent("folder:", body)
