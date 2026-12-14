# Create an OpenAI Audit Logs integration account returns "Created" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.create_open_ai_audit_logs_integration_account".to_sym] = true
end
api_instance = DatadogAPIClient::V2::OpenAIAuditLogsIntegrationAPI.new

body = DatadogAPIClient::V2::OpenAIAuditLogsIntegrationAccountCreateRequest.new({
  data: DatadogAPIClient::V2::OpenAIAuditLogsIntegrationAccountCreateData.new({
    attributes: DatadogAPIClient::V2::OpenAIAuditLogsIntegrationAccountCreateAttributes.new({
      name: "openai-audit-logs-acme",
      authentication: DatadogAPIClient::V2::OpenAIAuditLogsIntegrationAccountBearerTokenAuthRequest.new({
        auth_type: DatadogAPIClient::V2::OpenAIAuditLogsIntegrationAccountBearerTokenAuthType::BEARER_TOKEN,
        token: "your-token",
      }),
      dataflows: DatadogAPIClient::V2::OpenAIAuditLogsIntegrationDataflowsRequest.new({
        openai_audit_logs: DatadogAPIClient::V2::OpenAIAuditLogsAuditLogsIntegrationDataflowRequest.new({
          enabled: true,
        }),
      }),
    }),
    type: DatadogAPIClient::V2::IntegrationAccountType::INTEGRATION_ACCOUNT,
  }),
})
p api_instance.create_open_ai_audit_logs_integration_account(body)
