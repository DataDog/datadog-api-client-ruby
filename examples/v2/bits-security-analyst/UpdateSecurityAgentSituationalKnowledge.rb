# Update situational knowledge returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.update_security_agent_situational_knowledge".to_sym] = true
end
api_instance = DatadogAPIClient::V2::BitsSecurityAnalystAPI.new

body = DatadogAPIClient::V2::SecurityAgentSituationalKnowledgeUpdateRequest.new({
  data: DatadogAPIClient::V2::SecurityAgentSituationalKnowledgeUpdateData.new({
    attributes: DatadogAPIClient::V2::SecurityAgentSituationalKnowledgeUpdateAttributes.new({
      applicable_datasource: "aws_cloudtrail",
      content: "Security team is running an authorized scan from 203.0.113.10 through next Monday.",
      expected_version: 1,
      expires_at: "2026-12-31T23:59:59Z",
      status: DatadogAPIClient::V2::SecurityAgentSituationalKnowledgeStatus::ENABLED,
      tags: [
        "source:cloudtrail",
      ],
      title: "Planned penetration test",
    }),
    type: DatadogAPIClient::V2::SecurityAgentSituationalKnowledgeType::SITUATIONAL_KNOWLEDGE,
  }),
})
p api_instance.update_security_agent_situational_knowledge("knowledge_id", body)
