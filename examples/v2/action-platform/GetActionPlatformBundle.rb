# Get an action bundle manifest returns "OK" response

require "datadog_api_client"
api_instance = DatadogAPIClient::V2::ActionPlatformAPI.new
p api_instance.get_action_platform_bundle("bundle_name")
