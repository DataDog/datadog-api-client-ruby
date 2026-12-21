# List notebook folders returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.create_folder".to_sym] = true
  config.unstable_operations["v2.delete_folder".to_sym] = true
  config.unstable_operations["v2.list_folders".to_sym] = true
end
api_instance = DatadogAPIClient::V2::NotebooksFoldersAPI.new

# there is a valid "folder" in the system
FOLDER_DATA_ATTRIBUTES_NAME = ENV["FOLDER_DATA_ATTRIBUTES_NAME"]
opts = {
  filter_q: FOLDER_DATA_ATTRIBUTES_NAME,
  page_number: 1,
  page_size: 1,
}
p api_instance.list_folders(opts)
