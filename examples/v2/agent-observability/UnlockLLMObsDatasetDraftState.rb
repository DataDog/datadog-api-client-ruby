# Unlock Agent Observability dataset draft state returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
end
api_instance = DatadogAPIClient::V2::AgentObservabilityAPI.new
p api_instance.unlock_llm_obs_dataset_draft_state("project_id", "dataset_id")
