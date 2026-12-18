# Create an OpenAI Compliance integration account returns "Created" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.create_open_ai_compliance_integration_account".to_sym] = true
end
api_instance = DatadogAPIClient::V2::OpenAIComplianceIntegrationAPI.new

body = DatadogAPIClient::V2::OpenAIComplianceIntegrationAccountCreateRequest.new({
  data: DatadogAPIClient::V2::OpenAIComplianceIntegrationAccountCreateData.new({
    attributes: DatadogAPIClient::V2::OpenAIComplianceIntegrationAccountCreateAttributes.new({
      name: "openai-compliance-acme",
      authentication: DatadogAPIClient::V2::OpenAIComplianceIntegrationAccountBearerTokenAuthRequest.new({
        auth_type: DatadogAPIClient::V2::OpenAIComplianceIntegrationAccountBearerTokenAuthType::BEARER_TOKEN,
        token: "your-token",
      }),
      settings: DatadogAPIClient::V2::OpenAIComplianceIntegrationAccountSettingsRequest.new({
        openai_compliance_workspace_id: "11111111-aaaa-bbbb-cccc-dddddddddddd",
      }),
      dataflows: DatadogAPIClient::V2::OpenAIComplianceIntegrationDataflowsRequest.new({
        openai_compliance_audit_logs: DatadogAPIClient::V2::OpenAIComplianceAuditLogsIntegrationDataflowRequest.new({
          enabled: true,
        }),
        openai_compliance_auth_logs: DatadogAPIClient::V2::OpenAIComplianceAuthLogsIntegrationDataflowRequest.new({
          enabled: true,
        }),
        openai_compliance_app_auth_logs: DatadogAPIClient::V2::OpenAIComplianceAppAuthLogsIntegrationDataflowRequest.new({
          enabled: true,
        }),
        openai_compliance_codex_security_logs: DatadogAPIClient::V2::OpenAIComplianceCodexSecurityLogsIntegrationDataflowRequest.new({
          enabled: true,
        }),
        openai_compliance_app_logs: DatadogAPIClient::V2::OpenAIComplianceAppLogsIntegrationDataflowRequest.new({
          enabled: true,
        }),
        openai_compliance_codex_logs: DatadogAPIClient::V2::OpenAIComplianceCodexLogsIntegrationDataflowRequest.new({
          enabled: true,
        }),
        openai_compliance_conversation_messages: DatadogAPIClient::V2::OpenAIComplianceConversationMessagesIntegrationDataflowRequest.new({
          enabled: true,
        }),
        openai_compliance_agent_console: DatadogAPIClient::V2::OpenAIComplianceAgentConsoleIntegrationDataflowRequest.new({
          enabled: true,
        }),
      }),
    }),
    type: DatadogAPIClient::V2::IntegrationAccountType::INTEGRATION_ACCOUNT,
  }),
})
p api_instance.create_open_ai_compliance_integration_account(body)
