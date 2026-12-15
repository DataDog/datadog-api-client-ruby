# Update an Azure OpenAI integration account returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.update_azure_open_ai_integration_account".to_sym] = true
end
api_instance = DatadogAPIClient::V2::AzureOpenAIIntegrationAPI.new

body = DatadogAPIClient::V2::AzureOpenAIIntegrationAccountUpdateRequest.new({
  data: DatadogAPIClient::V2::AzureOpenAIIntegrationAccountUpdateData.new({
    attributes: DatadogAPIClient::V2::AzureOpenAIIntegrationAccountUpdateAttributes.new({
      name: "azure-openai-acme",
      authentication: DatadogAPIClient::V2::AzureOpenAIIntegrationAccountBearerTokenAuthUpdate.new({
        auth_type: DatadogAPIClient::V2::AzureOpenAIIntegrationAccountBearerTokenAuthType::BEARER_TOKEN,
        token: "your-token",
      }),
      settings: DatadogAPIClient::V2::AzureOpenAIIntegrationAccountSettingsUpdate.new({
        resource_id: "my-openai-resource",
        deployment_id: "gpt-4o-evaluations",
        model_version: "2024-08-01-preview",
      }),
    }),
    id: "9e2b5d71-3c8a-4f16-b7d4-0a6e1c9f2d58",
    type: DatadogAPIClient::V2::IntegrationAccountType::INTEGRATION_ACCOUNT,
  }),
})
p api_instance.update_azure_open_ai_integration_account("account_id", body)
