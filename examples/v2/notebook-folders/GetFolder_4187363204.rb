# Get a notebook folder with direct contents returns "OK" response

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

# there is a valid "folder" in the system
FOLDER_DATA_ID = ENV["FOLDER_DATA_ID"]
opts = {
  include: FolderInclude::ITEMS,
}
p api_instance.get_folder(FOLDER_DATA_ID, opts)
