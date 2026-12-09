# Set a detection rule activation returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.update_security_agent_rule_activation".to_sym] = true
end
api_instance = DatadogAPIClient::V2::BitsSecurityAnalystAPI.new

body = DatadogAPIClient::V2::SecurityAgentRuleActivationUpdateRequest.new({
  data: DatadogAPIClient::V2::SecurityAgentRuleActivationUpdateData.new({
    attributes: DatadogAPIClient::V2::SecurityAgentRuleActivationUpdateAttributes.new({
      enabled: true,
    }),
    type: DatadogAPIClient::V2::SecurityAgentRuleActivationType::RULE_ACTIVATION,
  }),
})
p api_instance.update_security_agent_rule_activation("abc-def-ghi", body)
