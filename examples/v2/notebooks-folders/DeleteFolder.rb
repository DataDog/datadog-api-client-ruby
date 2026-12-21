# Delete a notebook folder returns "No Content" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.create_folder".to_sym] = true
  config.unstable_operations["v2.delete_folder".to_sym] = true
end
api_instance = DatadogAPIClient::V2::NotebooksFoldersAPI.new

# there is a valid "folder" in the system
FOLDER_DATA_ID = ENV["FOLDER_DATA_ID"]
api_instance.delete_folder(FOLDER_DATA_ID)
