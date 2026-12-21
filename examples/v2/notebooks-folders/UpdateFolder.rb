# Update a notebook folder returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.create_folder".to_sym] = true
  config.unstable_operations["v2.delete_folder".to_sym] = true
  config.unstable_operations["v2.update_folder".to_sym] = true
end
api_instance = DatadogAPIClient::V2::NotebooksFoldersAPI.new

# there is a valid "folder" in the system
FOLDER_DATA_ID = ENV["FOLDER_DATA_ID"]

body = DatadogAPIClient::V2::FolderUpdateRequest.new({
  data: DatadogAPIClient::V2::FolderUpdateData.new({
    type: DatadogAPIClient::V2::FolderType::FOLDERS,
    id: FOLDER_DATA_ID,
    attributes: DatadogAPIClient::V2::FolderUpdateAttributes.new({
      name: "nbk-876-bdd-updated-Example-Notebooks-Folder",
      description: "Updated by the API BDD suite",
    }),
  }),
})
p api_instance.update_folder(FOLDER_DATA_ID, body)
