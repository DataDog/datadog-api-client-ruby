# Update an OpenAI Audit Logs integration account returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.update_open_ai_audit_logs_integration_account".to_sym] = true
end
api_instance = DatadogAPIClient::V2::OpenAIAuditLogsIntegrationAPI.new

body = DatadogAPIClient::V2::OpenAIAuditLogsIntegrationAccountUpdateRequest.new({
  data: DatadogAPIClient::V2::OpenAIAuditLogsIntegrationAccountUpdateData.new({
    attributes: DatadogAPIClient::V2::OpenAIAuditLogsIntegrationAccountUpdateAttributes.new({
      name: "openai-audit-logs-acme",
      authentication: DatadogAPIClient::V2::OpenAIAuditLogsIntegrationAccountBearerTokenAuthUpdate.new({
        auth_type: DatadogAPIClient::V2::OpenAIAuditLogsIntegrationAccountBearerTokenAuthType::BEARER_TOKEN,
        token: "your-token",
      }),
      dataflows: DatadogAPIClient::V2::OpenAIAuditLogsIntegrationDataflowsRequest.new({
        openai_audit_logs: DatadogAPIClient::V2::OpenAIAuditLogsAuditLogsIntegrationDataflowRequest.new({
          enabled: true,
        }),
      }),
    }),
    id: "4c7e9a21-6f3d-4b8e-a5c2-9d1e7f0b3a64",
    type: DatadogAPIClient::V2::IntegrationAccountType::INTEGRATION_ACCOUNT,
  }),
})
p api_instance.update_open_ai_audit_logs_integration_account("account_id", body)
