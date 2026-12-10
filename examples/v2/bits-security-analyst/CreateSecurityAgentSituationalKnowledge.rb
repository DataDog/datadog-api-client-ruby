# Create a situational knowledge entry returns "Created" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.create_security_agent_situational_knowledge".to_sym] = true
end
api_instance = DatadogAPIClient::V2::BitsSecurityAnalystAPI.new

body = DatadogAPIClient::V2::SecurityAgentSituationalKnowledgeRequest.new({
  data: DatadogAPIClient::V2::SecurityAgentSituationalKnowledgeRequestData.new({
    attributes: DatadogAPIClient::V2::SecurityAgentSituationalKnowledgeRequestAttributes.new({
      applicable_datasource: "cloudtrail",
      approve: false,
      content: "The backup-runner service account logs in from 10.0.0.0/8 every night at 02:00 UTC.",
      expected_version: 2,
      expiration_time: "2027-01-01T00:00:00Z",
      knowledge_source_id: "run-42",
      status: DatadogAPIClient::V2::SecurityAgentSituationalKnowledgeNonDeletedStatus::ENABLED,
      tags: [
        "service:backup-runner",
      ],
      title: "Nightly backup job",
    }),
    type: DatadogAPIClient::V2::SecurityAgentSituationalKnowledgeType::BITS_AI_ANALYST_SITUATIONAL_KNOWLEDGE,
  }),
})
p api_instance.create_security_agent_situational_knowledge(body)
