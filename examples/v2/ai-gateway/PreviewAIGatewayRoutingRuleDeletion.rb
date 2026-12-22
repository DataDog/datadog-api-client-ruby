# Preview deletion of an AI Gateway routing rule returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.preview_ai_gateway_routing_rule_deletion".to_sym] = true
end
api_instance = DatadogAPIClient::V2::AIGatewayAPI.new
p api_instance.preview_ai_gateway_routing_rule_deletion("slug")
