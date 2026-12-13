# Remove items from a notebook folder returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.remove_folder_items".to_sym] = true
end
api_instance = DatadogAPIClient::V2::NotebookFoldersAPI.new

body = DatadogAPIClient::V2::FolderItemsRequest.new({
  data: [
    DatadogAPIClient::V2::FolderNotebookResourceIdentifier.new({
      id: "12345",
      type: DatadogAPIClient::V2::FolderNotebookType::NOTEBOOKS,
    }),
  ],
})
p api_instance.remove_folder_items("9b1deb4d-3b7d-4bad-9bdd-2b0d7b3dcb6d", body)
