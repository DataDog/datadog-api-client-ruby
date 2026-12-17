# Update a cloud integration account returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.update_cloud_integration_account".to_sym] = true
end
api_instance = DatadogAPIClient::V2::CloudIntegrationsAPI.new

body = DatadogAPIClient::V2::CloudIntegrationAccountUpdateRequest.new({
  data: DatadogAPIClient::V2::CloudIntegrationAccountUpdateData.new({
    attributes: DatadogAPIClient::V2::CloudIntegrationAccountUpdateAttributes.new({
      name: "nebius-prod-renamed",
      settings: DatadogAPIClient::V2::CloudIntegrationAccountSettings.new({}),
      secrets: DatadogAPIClient::V2::CloudIntegrationAccountSecrets.new({}),
    }),
    id: "1af25599-a5ca-4885-9aca-f4b7ee3f7e01",
    type: DatadogAPIClient::V2::CloudIntegrationAccountType::ACCOUNT,
  }),
})
p api_instance.update_cloud_integration_account("integration", "account_id", body)
