# Set an action connection binding returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.update_security_agent_action_connection".to_sym] = true
end
api_instance = DatadogAPIClient::V2::BitsSecurityAnalystAPI.new

body = DatadogAPIClient::V2::SecurityAgentActionConnectionUpdateRequest.new({
  data: DatadogAPIClient::V2::SecurityAgentActionConnectionUpdateData.new({
    attributes: DatadogAPIClient::V2::SecurityAgentActionConnectionUpdateAttributes.new({
      connection_id: "3f2504e0-4f89-11d3-9a0c-0305e82c3301",
    }),
    type: DatadogAPIClient::V2::SecurityAgentActionConnectionType::ACTION_CONNECTION_BINDING,
  }),
})
p api_instance.update_security_agent_action_connection("urlscan", body)
