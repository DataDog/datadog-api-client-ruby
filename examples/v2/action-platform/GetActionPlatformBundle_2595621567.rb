# Get an action bundle manifest

require "datadog_api_client"
api_instance = DatadogAPIClient::V2::ActionPlatformAPI.new
opts = {
  client: "WORKFLOWS",
}
p api_instance.get_action_platform_bundle("com.datadoghq.http", opts)
