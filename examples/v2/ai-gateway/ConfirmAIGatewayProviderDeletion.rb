# Confirm deletion of an AI Gateway provider returns "No Content" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.confirm_ai_gateway_provider_deletion".to_sym] = true
end
api_instance = DatadogAPIClient::V2::AIGatewayAPI.new
api_instance.confirm_ai_gateway_provider_deletion(9223372036854775807, "version")
