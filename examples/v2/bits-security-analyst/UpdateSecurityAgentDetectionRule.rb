# Update a Bits Security Analyst detection rule returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
end
api_instance = DatadogAPIClient::V2::BitsSecurityAnalystAPI.new

# there is a valid "security_rule" in the system
SECURITY_RULE_ID = ENV["SECURITY_RULE_ID"]

body = DatadogAPIClient::V2::SecurityAgentDetectionRuleUpdateRequest.new({
  data: DatadogAPIClient::V2::SecurityAgentDetectionRuleUpdateData.new({
    id: SECURITY_RULE_ID,
    type: DatadogAPIClient::V2::SecurityAgentDetectionRuleType::SECURITY_AGENT_DETECTION_RULE,
    attributes: DatadogAPIClient::V2::SecurityAgentDetectionRuleUpdateAttributes.new({
      enabled: false,
    }),
  }),
})
p api_instance.update_security_agent_detection_rule(SECURITY_RULE_ID, body)
