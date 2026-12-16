# Create a situational knowledge entry returns "Created" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.create_security_agent_situational_knowledge".to_sym] = true
end
api_instance = DatadogAPIClient::V2::BitsSecurityAnalystAPI.new

body = DatadogAPIClient::V2::SecurityAgentSituationalKnowledgeCreateRequest.new({
  data: DatadogAPIClient::V2::SecurityAgentSituationalKnowledgeCreateData.new({
    type: DatadogAPIClient::V2::SecurityAgentSituationalKnowledgeType::SITUATIONAL_KNOWLEDGE,
    attributes: DatadogAPIClient::V2::SecurityAgentSituationalKnowledgeCreateAttributes.new({
      title: "Example-Bits-Security-Analyst",
      content: "Large S3 reads from role backup-runner between 01:00 and 03:00 UTC are expected. Example-Bits-Security-Analyst",
      tags: [
        "service:backup",
      ],
      status: DatadogAPIClient::V2::SecurityAgentSituationalKnowledgeStatus::DISABLED,
    }),
  }),
})
p api_instance.create_security_agent_situational_knowledge(body)
