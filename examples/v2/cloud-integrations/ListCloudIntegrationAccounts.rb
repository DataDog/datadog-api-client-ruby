# List cloud integration accounts returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.list_cloud_integration_accounts".to_sym] = true
end
api_instance = DatadogAPIClient::V2::CloudIntegrationsAPI.new
p api_instance.list_cloud_integration_accounts("integration")
