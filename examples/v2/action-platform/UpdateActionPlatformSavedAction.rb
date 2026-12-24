# Update a saved action returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
end
api_instance = DatadogAPIClient::V2::ActionPlatformAPI.new

# there is a valid "saved_action" in the system
SAVED_ACTION_DATA_ID = ENV["SAVED_ACTION_DATA_ID"]

body = DatadogAPIClient::V2::ActionPlatformUpdateSavedActionRequest.new({
  data: DatadogAPIClient::V2::ActionPlatformUpdateSavedActionRequestData.new({
    type: "saved_actions",
    attributes: DatadogAPIClient::V2::ActionPlatformUpdateSavedActionRequestAttributes.new({
      name: "Updated saved action exampleactionplatform",
    }),
  }),
})
p api_instance.update_action_platform_saved_action(SAVED_ACTION_DATA_ID, body)
