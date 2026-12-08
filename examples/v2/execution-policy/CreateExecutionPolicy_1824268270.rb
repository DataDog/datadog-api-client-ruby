# Create an AWS execution policy with scope and account target returns "Created" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.create_execution_policy".to_sym] = true
end
api_instance = DatadogAPIClient::V2::ExecutionPolicyAPI.new

body = DatadogAPIClient::V2::ExecutionPolicyCreateRequest.new({
  data: DatadogAPIClient::V2::ExecutionPolicyCreateRequestData.new({
    type: DatadogAPIClient::V2::ExecutionPolicyType::EXECUTION_POLICY,
    attributes: DatadogAPIClient::V2::ExecutionPolicyWriteAttributes.new({
      name: "Cassette AWS Execution Policy exampleexecutionpolicy",
      effect: DatadogAPIClient::V2::ExecutionPolicyEffect::DENY,
      action_pattern: DatadogAPIClient::V2::ExecutionPolicyActionPattern.new({
        integration: DatadogAPIClient::V2::ExecutionPolicyIntegration::INTEGRATION_AWS,
        action_fqns: [
          "com.datadoghq.aws.s3.listS3Buckets",
        ],
      }),
      scope: DatadogAPIClient::V2::ExecutionPolicyScope.new({
        aws: DatadogAPIClient::V2::ExecutionPolicyAWSScope.new({
          rules: [
            DatadogAPIClient::V2::ExecutionPolicyAWSScopeRule.new({
              target_regions: [
                "us-east-1",
              ],
            }),
          ],
        }),
      }),
      targets: [
        DatadogAPIClient::V2::ExecutionPolicyTarget.new({
          name: "Test AWS account",
          agent_tags: [
            "aws_integration_id:34d69378-e778-4bfc-a513-4c8b49ca2676",
          ],
        }),
      ],
    }),
  }),
})
p api_instance.create_execution_policy(body)
