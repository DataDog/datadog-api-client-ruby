# Create a procedural knowledge entry returns "Created" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.create_security_agent_procedural_knowledge".to_sym] = true
end
api_instance = DatadogAPIClient::V2::BitsSecurityAnalystAPI.new

body = DatadogAPIClient::V2::SecurityAgentProceduralKnowledgeCreateRequest.new({
  data: DatadogAPIClient::V2::SecurityAgentProceduralKnowledgeCreateData.new({
    type: DatadogAPIClient::V2::SecurityAgentProceduralKnowledgeType::PROCEDURAL_KNOWLEDGE,
    attributes: DatadogAPIClient::V2::SecurityAgentProceduralKnowledgeCreateAttributes.new({
      name: "Example-Bits-Security-Analyst",
      content: "1. Check the user's recent VPN logins.\n2. Ask the user to confirm the login. Example-Bits-Security-Analyst",
      tags: [
        "source:okta",
      ],
      status: DatadogAPIClient::V2::SecurityAgentProceduralKnowledgeStatus::DISABLED,
    }),
  }),
})
p api_instance.create_security_agent_procedural_knowledge(body)
