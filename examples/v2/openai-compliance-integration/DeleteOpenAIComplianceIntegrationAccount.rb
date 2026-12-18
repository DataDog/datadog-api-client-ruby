# Delete an OpenAI Compliance integration account returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.delete_open_ai_compliance_integration_account".to_sym] = true
end
api_instance = DatadogAPIClient::V2::OpenAIComplianceIntegrationAPI.new
p api_instance.delete_open_ai_compliance_integration_account("account_id")
