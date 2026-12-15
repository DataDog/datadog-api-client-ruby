# Create an Azure OpenAI integration account returns "Created" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.create_azure_open_ai_integration_account".to_sym] = true
end
api_instance = DatadogAPIClient::V2::AzureOpenAIIntegrationAPI.new

body = DatadogAPIClient::V2::AzureOpenAIIntegrationAccountCreateRequest.new({
  data: DatadogAPIClient::V2::AzureOpenAIIntegrationAccountCreateData.new({
    attributes: DatadogAPIClient::V2::AzureOpenAIIntegrationAccountCreateAttributes.new({
      name: "azure-openai-acme",
      authentication: DatadogAPIClient::V2::AzureOpenAIIntegrationAccountBearerTokenAuthRequest.new({
        auth_type: DatadogAPIClient::V2::AzureOpenAIIntegrationAccountBearerTokenAuthType::BEARER_TOKEN,
        token: "your-token",
      }),
      settings: DatadogAPIClient::V2::AzureOpenAIIntegrationAccountSettingsRequest.new({
        resource_id: "my-openai-resource",
        deployment_id: "gpt-4o-evaluations",
        model_version: "2024-08-01-preview",
      }),
    }),
    type: DatadogAPIClient::V2::IntegrationAccountType::INTEGRATION_ACCOUNT,
  }),
})
p api_instance.create_azure_open_ai_integration_account(body)
