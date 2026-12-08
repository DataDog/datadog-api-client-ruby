# Create an Azure execution policy with scope and account target returns "Created" response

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
      name: "Cassette Azure Execution Policy exampleexecutionpolicy",
      effect: DatadogAPIClient::V2::ExecutionPolicyEffect::DENY,
      action_pattern: DatadogAPIClient::V2::ExecutionPolicyActionPattern.new({
        integration: DatadogAPIClient::V2::ExecutionPolicyIntegration::INTEGRATION_AZURE,
        action_fqns: [
          "com.datadoghq.azure.*",
        ],
      }),
      scope: DatadogAPIClient::V2::ExecutionPolicyScope.new({
        azure: DatadogAPIClient::V2::ExecutionPolicyAzureScope.new({
          rules: [
            DatadogAPIClient::V2::ExecutionPolicyAzureScopeRule.new({
              target_subscriptions: [
                "11111111-1111-1111-1111-111111111111",
              ],
            }),
          ],
        }),
      }),
      targets: [
        DatadogAPIClient::V2::ExecutionPolicyTarget.new({
          name: "Test Azure account",
          agent_tags: [
            "azure_client_id:33333333-3333-3333-3333-333333333333",
            "azure_tenant_id:22222222-2222-2222-2222-222222222222",
          ],
        }),
      ],
    }),
  }),
})
p api_instance.create_execution_policy(body)
