# Update a custom pricing rule returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.update_llm_obs_custom_pricing_rule".to_sym] = true
end
api_instance = DatadogAPIClient::V2::AgentObservabilityAPI.new

body = DatadogAPIClient::V2::LLMObsCustomPricingRuleUpdateRequest.new({
  data: DatadogAPIClient::V2::LLMObsCustomPricingRuleUpdateData.new({
    attributes: DatadogAPIClient::V2::LLMObsCustomPricingRuleUpdateAttributes.new({
      applies_to_tools: nil,
      cache_audio_read_mtok: nil,
      cache_image_read_mtok: nil,
      cache_read_input_mtok: nil,
      cache_write_mtok: nil,
      extra_tiers: [
        DatadogAPIClient::V2::LLMObsCustomPricingTier.new({
          cache_audio_read_mtok: 0.5,
          cache_image_read_mtok: 0.5,
          cache_read_input_mtok: 0.5,
          cache_write_mtok: 3.75,
          input_audio_mtok: 40,
          input_image_mtok: 5,
          min_input_tokens: 200000,
          non_cached_input_mtok: 5,
          output_audio_mtok: 80,
          output_image_mtok: 40,
          output_mtok: 22.5,
          storage_search_kcall: 2.5,
          web_search_kcall: 10,
        }),
      ],
      input_audio_mtok: nil,
      input_image_mtok: nil,
      model_id: "gpt-4o",
      model_match: nil,
      multiplier: nil,
      non_cached_input_mtok: nil,
      output_audio_mtok: nil,
      output_image_mtok: nil,
      output_mtok: 3,
      provider_id: "openai",
      rule_type: DatadogAPIClient::V2::LLMObsCustomPricingRuleKind::CUSTOM_CATALOG_RATES,
      service_tier: DatadogAPIClient::V2::LLMObsCustomPricingServiceTier::STANDARD,
      storage_search_kcall: nil,
      web_search_kcall: nil,
    }),
    type: DatadogAPIClient::V2::LLMObsCustomPricingRuleType::CUSTOM_PRICING_RULES,
  }),
})
p api_instance.update_llm_obs_custom_pricing_rule("9b1deb4d-3b7d-4bad-9bdd-2b0d7b3dcb6d", body)
