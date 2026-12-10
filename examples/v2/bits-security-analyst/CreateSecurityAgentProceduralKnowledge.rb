# Create a procedural knowledge entry returns "Created" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.create_security_agent_procedural_knowledge".to_sym] = true
end
api_instance = DatadogAPIClient::V2::BitsSecurityAnalystAPI.new

body = DatadogAPIClient::V2::SecurityAgentProceduralKnowledgeRequest.new({
  data: DatadogAPIClient::V2::SecurityAgentProceduralKnowledgeRequestData.new({
    attributes: DatadogAPIClient::V2::SecurityAgentProceduralKnowledgeRequestAttributes.new({
      content: "1. Check the user's recent VPN logins.\n2. Ask the user to confirm the login.",
      name: "Triage impossible travel",
      status: DatadogAPIClient::V2::SecurityAgentProceduralKnowledgeStatus::ENABLED,
      tags: [
        "source:okta",
      ],
    }),
    type: DatadogAPIClient::V2::SecurityAgentProceduralKnowledgeType::BITS_AI_ANALYST_PROCEDURAL_KNOWLEDGE,
  }),
})
p api_instance.create_security_agent_procedural_knowledge(body)
