# List deployment gate evaluation feedback returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.list_deployment_gate_evaluation_feedback".to_sym] = true
end
api_instance = DatadogAPIClient::V2::DeploymentGatesAPI.new
p api_instance.list_deployment_gate_evaluation_feedback("7853af70-e6bf-49d8-a6cc-1b9b50ef0537")
