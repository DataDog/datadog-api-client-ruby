# List saved actions returns "OK" response with pagination

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
end
api_instance = DatadogAPIClient::V2::ActionPlatformAPI.new
api_instance.list_action_platform_saved_actions_with_pagination() { |item| puts item }
