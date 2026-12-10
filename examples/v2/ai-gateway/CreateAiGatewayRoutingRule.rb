# Create an AI Gateway routing rule returns "Created" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.create_ai_gateway_routing_rule".to_sym] = true
end
api_instance = DatadogAPIClient::V2::AIGatewayAPI.new

body = DatadogAPIClient::V2::AiGatewayRoutingRuleCreateRequest.new({
  data: DatadogAPIClient::V2::AiGatewayRoutingRuleCreateData.new({
    attributes: DatadogAPIClient::V2::AiGatewayRoutingRuleCreateAttributes.new({
      description: "Routes coding traffic to the fastest available model.",
      display_name: "Coding fallback",
      fallback_status_codes: [
        DatadogAPIClient::V2::AiGatewayRoutingRuleFallbackStatusCode::BAD_REQUEST,
      ],
      initial_bindings: [
        DatadogAPIClient::V2::AiGatewayProviderInitialBinding.new({
          principals: [
            "org:11111111-1111-1111-1111-111111111111",
          ],
          relation: DatadogAPIClient::V2::AiGatewayProviderInitialBindingRelation::VIEWER,
        }),
      ],
      slug: "coding",
      tiers: [
        DatadogAPIClient::V2::AiGatewayRoutingRuleTierRequest.new({
          classifier: DatadogAPIClient::V2::AiGatewayRoutingClassifierRequest.new({
            confidence_threshold: 0.5,
            context: "Requests come from engineers.",
            model: "gpt-6-luna",
            provider: "openai",
          }),
          ordering: DatadogAPIClient::V2::AiGatewayNullableRoutingRuleTierOrdering::CONFIGURED,
          targets: [
            DatadogAPIClient::V2::AiGatewayRoutingRuleTargetRequest.new({
              default: false,
              id: 901,
              model: "gpt-5.2-codex",
              model_id: 101,
              provider: "prod-us",
              reasoning_level: DatadogAPIClient::V2::AiGatewayRoutingReasoningLevel::MEDIUM,
              rubric: "Short factual questions.",
              slug: "coding-fallback",
              type: DatadogAPIClient::V2::AiGatewayRoutingRuleTargetType::MODEL,
              weight: 70,
            }),
          ],
        }),
      ],
    }),
    type: DatadogAPIClient::V2::AiGatewayRoutingRuleType::ROUTING_RULES,
  }),
})
p api_instance.create_ai_gateway_routing_rule(body)
