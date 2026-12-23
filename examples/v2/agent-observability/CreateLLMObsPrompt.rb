# Create an Agent Observability prompt returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
end
api_instance = DatadogAPIClient::V2::AgentObservabilityAPI.new

body = DatadogAPIClient::V2::LLMObsCreatePromptRequest.new({
  data: DatadogAPIClient::V2::LLMObsCreatePromptData.new({
    type: DatadogAPIClient::V2::LLMObsPromptType::PROMPT_TEMPLATES,
    attributes: DatadogAPIClient::V2::LLMObsCreatePromptDataAttributes.new({
      prompt_id: "customer-support-assistant",
      template: "You are a helpful assistant for {{audience}}.",
      config: DatadogAPIClient::V2::LLMObsPromptConfig.new({}),
      labels: [
        DatadogAPIClient::V2::LLMObsPromptVersionLabel::PRODUCTION,
      ],
      env_ids: [],
    }),
  }),
})
p api_instance.create_llm_obs_prompt(body)
