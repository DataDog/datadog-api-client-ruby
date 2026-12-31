# Delete a custom pricing rule returns "No Content" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.delete_llm_obs_custom_pricing_rule".to_sym] = true
end
api_instance = DatadogAPIClient::V2::AgentObservabilityAPI.new
api_instance.delete_llm_obs_custom_pricing_rule("9b1deb4d-3b7d-4bad-9bdd-2b0d7b3dcb6d")
