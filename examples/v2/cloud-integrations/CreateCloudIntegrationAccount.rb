# Create a cloud integration account returns "Created" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.create_cloud_integration_account".to_sym] = true
end
api_instance = DatadogAPIClient::V2::CloudIntegrationsAPI.new

body = DatadogAPIClient::V2::CloudIntegrationAccountCreateRequest.new({
  data: DatadogAPIClient::V2::CloudIntegrationAccountCreateData.new({
    attributes: DatadogAPIClient::V2::CloudIntegrationAccountCreateAttributes.new({
      name: "nebius-prod",
      settings: DatadogAPIClient::V2::CloudIntegrationAccountSettings.new({}),
      secrets: DatadogAPIClient::V2::CloudIntegrationAccountSecrets.new({}),
    }),
    type: DatadogAPIClient::V2::CloudIntegrationAccountType::ACCOUNT,
  }),
})
p api_instance.create_cloud_integration_account("integration", body)
