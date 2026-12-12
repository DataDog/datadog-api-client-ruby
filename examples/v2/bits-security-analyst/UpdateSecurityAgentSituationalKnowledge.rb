# Update a situational knowledge entry returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.create_security_agent_situational_knowledge".to_sym] = true
  config.unstable_operations["v2.update_security_agent_situational_knowledge".to_sym] = true
end
api_instance = DatadogAPIClient::V2::BitsSecurityAnalystAPI.new

# there is a valid "situational_knowledge" in the system
SITUATIONAL_KNOWLEDGE_DATA_ID = ENV["SITUATIONAL_KNOWLEDGE_DATA_ID"]

body = DatadogAPIClient::V2::SecurityAgentSituationalKnowledgeUpdateRequest.new({
  data: DatadogAPIClient::V2::SecurityAgentSituationalKnowledgeUpdateData.new({
    id: SITUATIONAL_KNOWLEDGE_DATA_ID,
    type: DatadogAPIClient::V2::SecurityAgentSituationalKnowledgeType::SITUATIONAL_KNOWLEDGE,
    attributes: DatadogAPIClient::V2::SecurityAgentSituationalKnowledgeUpdateAttributes.new({
      title: "Example-Bits-Security-Analyst",
      content: "Large S3 reads from role backup-runner between 01:00 and 04:00 UTC are expected. Example-Bits-Security-Analyst",
      tags: [
        "service:backup",
      ],
      status: DatadogAPIClient::V2::SecurityAgentSituationalKnowledgeStatus::DISABLED,
    }),
  }),
})
p api_instance.update_security_agent_situational_knowledge(SITUATIONAL_KNOWLEDGE_DATA_ID, body)
