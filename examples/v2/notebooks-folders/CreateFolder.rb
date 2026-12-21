# Create a notebook folder returns "Created" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.create_folder".to_sym] = true
  config.unstable_operations["v2.delete_folder".to_sym] = true
end
api_instance = DatadogAPIClient::V2::NotebooksFoldersAPI.new

body = DatadogAPIClient::V2::FolderCreateRequest.new({
  data: DatadogAPIClient::V2::FolderCreateData.new({
    type: DatadogAPIClient::V2::FolderType::FOLDERS,
    attributes: DatadogAPIClient::V2::FolderCreateAttributes.new({
      name: "nbk-876-bdd-create-Example-Notebooks-Folder",
      description: "Created by the API BDD suite",
    }),
  }),
})
p api_instance.create_folder(body)
