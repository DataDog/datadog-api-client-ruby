# Update a procedural knowledge entry returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.create_security_agent_procedural_knowledge".to_sym] = true
  config.unstable_operations["v2.update_security_agent_procedural_knowledge".to_sym] = true
end
api_instance = DatadogAPIClient::V2::BitsSecurityAnalystAPI.new

# there is a valid "procedural_knowledge" in the system
PROCEDURAL_KNOWLEDGE_DATA_ATTRIBUTES_NAME = ENV["PROCEDURAL_KNOWLEDGE_DATA_ATTRIBUTES_NAME"]
PROCEDURAL_KNOWLEDGE_DATA_ID = ENV["PROCEDURAL_KNOWLEDGE_DATA_ID"]

body = DatadogAPIClient::V2::SecurityAgentProceduralKnowledgeUpdateRequest.new({
  data: DatadogAPIClient::V2::SecurityAgentProceduralKnowledgeUpdateData.new({
    id: PROCEDURAL_KNOWLEDGE_DATA_ID,
    type: DatadogAPIClient::V2::SecurityAgentProceduralKnowledgeType::PROCEDURAL_KNOWLEDGE,
    attributes: DatadogAPIClient::V2::SecurityAgentProceduralKnowledgeUpdateAttributes.new({
      name: PROCEDURAL_KNOWLEDGE_DATA_ATTRIBUTES_NAME,
      content: "1. Check the user's recent VPN logins.\n2. Check the device posture.\n3. Ask the user to confirm the login. Example-Bits-Security-Analyst",
      tags: [
        "source:okta",
      ],
      status: DatadogAPIClient::V2::SecurityAgentProceduralKnowledgeStatus::DISABLED,
    }),
  }),
})
p api_instance.update_security_agent_procedural_knowledge(PROCEDURAL_KNOWLEDGE_DATA_ID, body)
