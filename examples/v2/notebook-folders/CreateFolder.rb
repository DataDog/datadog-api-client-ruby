# Create a notebook folder returns "Created" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.create_folder".to_sym] = true
end
api_instance = DatadogAPIClient::V2::NotebookFoldersAPI.new

body = DatadogAPIClient::V2::FolderCreateRequest.new({
  data: DatadogAPIClient::V2::FolderCreateData.new({
    attributes: DatadogAPIClient::V2::FolderCreateAttributes.new({
      description: nil,
      name: "L",
    }),
    relationships: DatadogAPIClient::V2::FolderCreateRelationships.new({
      items: DatadogAPIClient::V2::FolderItemsRequest.new({
        data: [
          DatadogAPIClient::V2::FolderNotebookResourceIdentifier.new({
            id: "12345",
            type: DatadogAPIClient::V2::FolderNotebookType::NOTEBOOKS,
          }),
        ],
      }),
    }),
    type: DatadogAPIClient::V2::FolderType::FOLDERS,
  }),
})
p api_instance.create_folder(body)
