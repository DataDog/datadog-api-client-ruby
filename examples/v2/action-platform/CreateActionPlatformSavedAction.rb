# Create a saved action returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
end
api_instance = DatadogAPIClient::V2::ActionPlatformAPI.new

body = DatadogAPIClient::V2::ActionPlatformCreateSavedActionRequest.new({
  data: DatadogAPIClient::V2::ActionPlatformCreateSavedActionRequestData.new({
    attributes: DatadogAPIClient::V2::ActionPlatformCreateSavedActionRequestAttributes.new({
      action_display_name: "HTTP request",
      action_fqn: "com.datadoghq.http.request",
      description: "example",
      name: "HTTP request",
      snippet_data: DatadogAPIClient::V2::ActionPlatformSavedActionRequestSnippet.new({
        action_inputs: [
          DatadogAPIClient::V2::ActionPlatformSavedActionInput.new({
            name: "url",
          }),
        ],
        connection_id: "example",
      }),
      visibility: DatadogAPIClient::V2::ActionPlatformSavedActionAttributesVisibility::USER,
    }),
    type: "snippets",
  }),
})
p api_instance.create_action_platform_saved_action(body)
