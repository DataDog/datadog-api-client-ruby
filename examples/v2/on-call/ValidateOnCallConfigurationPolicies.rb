# Validate a notification rule change returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.validate_on_call_configuration_policies".to_sym] = true
end
api_instance = DatadogAPIClient::V2::OnCallAPI.new

body = DatadogAPIClient::V2::ConfigurationPolicyValidationRequest.new({
  data: DatadogAPIClient::V2::ConfigurationPolicyValidationRequestData.new({
    attributes: DatadogAPIClient::V2::ConfigurationPolicyValidationRequestAttributes.new({
      notification_rule: DatadogAPIClient::V2::ConfigurationPolicyValidationNotificationRule.new({
        category: DatadogAPIClient::V2::OnCallNotificationRuleCategory::HIGH_URGENCY,
        channel_type: DatadogAPIClient::V2::ConfigurationPolicyValidationChannelType::EMAIL,
        delay_minutes: 15,
      }),
      notification_rule_id: "1562fab3-a8c2-49e2-8f3a-28dcda2405e2",
      policy_type: DatadogAPIClient::V2::ConfigurationPolicyPolicyType::NOTIFICATION_PROFILE,
    }),
    type: DatadogAPIClient::V2::ConfigurationPolicyValidationType::CONFIGURATION_POLICY_VALIDATIONS,
  }),
})
p api_instance.validate_on_call_configuration_policies(body)
