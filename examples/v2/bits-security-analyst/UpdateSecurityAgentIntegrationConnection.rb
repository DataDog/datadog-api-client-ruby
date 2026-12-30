# Set an integration connection returns "OK" response

require "datadog_api_client"
api_instance = DatadogAPIClient::V2::BitsSecurityAnalystAPI.new

# there is a valid "action_connection" in the system
ACTION_CONNECTION_DATA_ID = ENV["ACTION_CONNECTION_DATA_ID"]

body = DatadogAPIClient::V2::SecurityAgentIntegrationConnectionUpdateRequest.new({
  data: DatadogAPIClient::V2::SecurityAgentIntegrationConnectionData.new({
    id: "aws",
    type: DatadogAPIClient::V2::SecurityAgentIntegrationConnectionType::INTEGRATION_CONNECTIONS,
    attributes: DatadogAPIClient::V2::SecurityAgentIntegrationConnectionAttributes.new({
      connection_id: ACTION_CONNECTION_DATA_ID,
    }),
  }),
})
p api_instance.update_security_agent_integration_connection("aws", body)
