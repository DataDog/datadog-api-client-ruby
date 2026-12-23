# List deployment gate feedback returns "OK" response with pagination

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.list_deployment_gate_feedback".to_sym] = true
end
api_instance = DatadogAPIClient::V2::DeploymentGatesAPI.new
api_instance.list_deployment_gate_feedback_with_pagination("1b8b7a52-5f2e-4b55-9d2a-6c7f9e8a1d01") { |item| puts item }
