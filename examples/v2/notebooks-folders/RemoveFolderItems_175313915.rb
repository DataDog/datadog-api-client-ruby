# Detach initial folder contents returns empty linkage

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.create_folder".to_sym] = true
  config.unstable_operations["v2.delete_folder".to_sym] = true
  config.unstable_operations["v2.remove_folder_items".to_sym] = true
end
api_instance = DatadogAPIClient::V2::NotebooksFoldersAPI.new

# there is a valid "folder_with_initial_contents" in the system
FOLDER_WITH_INITIAL_CONTENTS_DATA_ID = ENV["FOLDER_WITH_INITIAL_CONTENTS_DATA_ID"]

# there is a valid "destination_folder" in the system
DESTINATION_FOLDER_DATA_ID = ENV["DESTINATION_FOLDER_DATA_ID"]

# there is a valid "notebook" in the system
NOTEBOOK_DATA_ID = ENV["NOTEBOOK_DATA_ID"]

body = DatadogAPIClient::V2::FolderItemsRequest.new({
  data: [
    DatadogAPIClient::V2::FolderResourceIdentifier.new({
      type: DatadogAPIClient::V2::FolderType::FOLDERS,
      id: DESTINATION_FOLDER_DATA_ID,
    }),
    DatadogAPIClient::V2::FolderNotebookResourceIdentifier.new({
      type: DatadogAPIClient::V2::FolderNotebookType::NOTEBOOKS,
      id: "123456",
    }),
  ],
})
p api_instance.remove_folder_items(FOLDER_WITH_INITIAL_CONTENTS_DATA_ID, body)
