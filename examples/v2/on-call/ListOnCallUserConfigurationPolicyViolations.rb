# List configuration policies a user violates returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.list_on_call_user_configuration_policy_violations".to_sym] = true
end
api_instance = DatadogAPIClient::V2::OnCallAPI.new
p api_instance.list_on_call_user_configuration_policy_violations("00000000-0000-0000-0000-000000000000")
