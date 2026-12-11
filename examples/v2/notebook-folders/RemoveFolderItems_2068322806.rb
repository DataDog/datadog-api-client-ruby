# Remove initial contents from a notebook folder returns empty linkage

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.add_folder_item_parent".to_sym] = true
  config.unstable_operations["v2.add_folder_items".to_sym] = true
  config.unstable_operations["v2.create_folder".to_sym] = true
  config.unstable_operations["v2.delete_folder".to_sym] = true
  config.unstable_operations["v2.get_folder".to_sym] = true
  config.unstable_operations["v2.list_folder_items".to_sym] = true
  config.unstable_operations["v2.list_folders".to_sym] = true
  config.unstable_operations["v2.remove_folder_item_parent".to_sym] = true
  config.unstable_operations["v2.remove_folder_items".to_sym] = true
  config.unstable_operations["v2.update_folder".to_sym] = true
  config.unstable_operations["v2.update_folder_item_parent".to_sym] = true
end
api_instance = DatadogAPIClient::V2::NotebookFoldersAPI.new

# there is a valid "folder_with_initial_contents" in the system
FOLDER_WITH_INITIAL_CONTENTS_DATA_ID = ENV["FOLDER_WITH_INITIAL_CONTENTS_DATA_ID"]

# there is a valid "destination_folder" in the system
DESTINATION_FOLDER_DATA_ID = ENV["DESTINATION_FOLDER_DATA_ID"]

body = DatadogAPIClient::V2::FolderItemsRequest.new({
  data: [
    DatadogAPIClient::V2::FolderResourceIdentifier.new({
      type: DatadogAPIClient::V2::FolderType::FOLDERS,
      id: DESTINATION_FOLDER_DATA_ID,
    }),
  ],
})
p api_instance.remove_folder_items(FOLDER_WITH_INITIAL_CONTENTS_DATA_ID, body)
