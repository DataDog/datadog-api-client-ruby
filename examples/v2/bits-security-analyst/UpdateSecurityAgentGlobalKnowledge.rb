# Update global knowledge returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.update_security_agent_global_knowledge".to_sym] = true
end
api_instance = DatadogAPIClient::V2::BitsSecurityAnalystAPI.new

body = DatadogAPIClient::V2::SecurityAgentGlobalKnowledgeUpdateRequest.new({
  data: DatadogAPIClient::V2::SecurityAgentGlobalKnowledgeUpdateData.new({
    attributes: DatadogAPIClient::V2::SecurityAgentGlobalKnowledgeUpdateAttributes.new({
      content: "Corporate VPN egress IPs are 198.51.100.0/24.",
    }),
    type: DatadogAPIClient::V2::SecurityAgentGlobalKnowledgeType::GLOBAL_KNOWLEDGE,
  }),
})
p api_instance.update_security_agent_global_knowledge(body)
