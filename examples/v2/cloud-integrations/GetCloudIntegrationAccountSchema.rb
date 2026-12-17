# Get a cloud integration account schema returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.get_cloud_integration_account_schema".to_sym] = true
end
api_instance = DatadogAPIClient::V2::CloudIntegrationsAPI.new
p api_instance.get_cloud_integration_account_schema("integration")
