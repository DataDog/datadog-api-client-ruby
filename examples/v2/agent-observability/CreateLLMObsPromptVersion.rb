# Create a new Agent Observability prompt version returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
end
api_instance = DatadogAPIClient::V2::AgentObservabilityAPI.new

body = DatadogAPIClient::V2::LLMObsCreatePromptVersionRequest.new({
  data: DatadogAPIClient::V2::LLMObsCreatePromptVersionData.new({
    type: DatadogAPIClient::V2::LLMObsPromptVersionType::PROMPT_TEMPLATE_VERSIONS,
    attributes: DatadogAPIClient::V2::LLMObsCreatePromptVersionDataAttributes.new({
      template: "You are a helpful assistant for {{audience}}.",
      config: DatadogAPIClient::V2::LLMObsPromptConfig.new({}),
      labels: [
        DatadogAPIClient::V2::LLMObsPromptVersionLabel::PRODUCTION,
      ],
      env_ids: [],
    }),
  }),
})
p api_instance.create_llm_obs_prompt_version("prompt_id", body)
