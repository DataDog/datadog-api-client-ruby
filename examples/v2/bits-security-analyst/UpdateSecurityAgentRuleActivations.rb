# Bulk update detection rule activations returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.update_security_agent_rule_activations".to_sym] = true
end
api_instance = DatadogAPIClient::V2::BitsSecurityAnalystAPI.new

body = DatadogAPIClient::V2::SecurityAgentRuleActivationsBulkUpdateRequest.new({
  data: DatadogAPIClient::V2::SecurityAgentRuleActivationsBulkUpdateData.new({
    attributes: DatadogAPIClient::V2::SecurityAgentRuleActivationsBulkUpdateAttributes.new({
      rules: [
        DatadogAPIClient::V2::SecurityAgentRuleActivationBulkItem.new({
          enabled: true,
          rule_id: "abc-def-ghi",
        }),
      ],
    }),
    type: DatadogAPIClient::V2::SecurityAgentRuleActivationsBulkUpdateType::RULE_ACTIVATIONS_BULK_UPDATE,
  }),
})
p api_instance.update_security_agent_rule_activations(body)
