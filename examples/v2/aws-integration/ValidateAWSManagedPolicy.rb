# Validate AWS managed policy returns "AWS managed policy validation result" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.validate_aws_managed_policy".to_sym] = true
end
api_instance = DatadogAPIClient::V2::AWSIntegrationAPI.new

body = DatadogAPIClient::V2::AWSManagedPolicyValidationRequest.new({
  data: DatadogAPIClient::V2::AWSManagedPolicyValidationRequestData.new({
    attributes: DatadogAPIClient::V2::AWSManagedPolicyValidationRequestAttributes.new({
      account_id: "123456789012",
      managed_policy_name: "SecurityAudit",
    }),
    type: DatadogAPIClient::V2::AWSManagedPolicyValidationType::MANAGED_POLICY_VALIDATION,
  }),
})
p api_instance.validate_aws_managed_policy(body)
