# List violations of an On-Call configuration policy returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.list_on_call_configuration_policy_violations".to_sym] = true
end
api_instance = DatadogAPIClient::V2::OnCallAPI.new
p api_instance.list_on_call_configuration_policy_violations("3f2c9c3e-5f5b-4c8f-9a5e-2f0e7b0d1a11")
