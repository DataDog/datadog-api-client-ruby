# Updating a saved action selects the resource by its path identifier

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
end
api_instance = DatadogAPIClient::V2::ActionPlatformAPI.new

# there is a valid "saved_action" in the system
SAVED_ACTION_DATA_ID = ENV["SAVED_ACTION_DATA_ID"]

body = DatadogAPIClient::V2::ActionPlatformUpdateSavedActionRequest.new({
  data: DatadogAPIClient::V2::ActionPlatformUpdateSavedActionRequestData.new({
    id: "00000000-0000-0000-0000-000000000000",
    type: "saved_actions",
    attributes: DatadogAPIClient::V2::ActionPlatformUpdateSavedActionRequestAttributes.new({
      name: "Updated saved action exampleactionplatform",
    }),
  }),
})
p api_instance.update_action_platform_saved_action(SAVED_ACTION_DATA_ID, body)
