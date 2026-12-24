# Delete a saved action returns "No Content" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
end
api_instance = DatadogAPIClient::V2::ActionPlatformAPI.new

# there is a valid "saved_action" in the system
SAVED_ACTION_DATA_ID = ENV["SAVED_ACTION_DATA_ID"]
api_instance.delete_action_platform_saved_action(SAVED_ACTION_DATA_ID)
