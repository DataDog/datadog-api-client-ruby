# Delete a custom evaluator configuration returns "No Content" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
end
api_instance = DatadogAPIClient::V2::AgentObservabilityAPI.new
api_instance.delete_llm_obs_custom_eval_config("eval_name")
