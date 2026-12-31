# Delete an On-Call configuration policy returns "No Content" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.delete_on_call_configuration_policy".to_sym] = true
end
api_instance = DatadogAPIClient::V2::OnCallAPI.new
api_instance.delete_on_call_configuration_policy("3f2c9c3e-5f5b-4c8f-9a5e-2f0e7b0d1a11")
