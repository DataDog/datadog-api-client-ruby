# Create an Agent filtering rule returns "Created" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.create_agent_filtering_rule".to_sym] = true
end
api_instance = DatadogAPIClient::V2::MetricsFilteringAPI.new

body = DatadogAPIClient::V2::MetricAgentFilteringRuleCreateRequest.new({
  data: DatadogAPIClient::V2::MetricAgentFilteringRuleCreateData.new({
    type: DatadogAPIClient::V2::MetricAgentFilteringRuleType::METRIC_AGENT_FILTERING_RULES,
    attributes: DatadogAPIClient::V2::MetricAgentFilteringRuleCreateAttributes.new({
      name: "my-rule",
      entries: [
        DatadogAPIClient::V2::MetricAgentFilteringEntryInput.new({
          type: DatadogAPIClient::V2::MetricAgentFilteringEntryType::METRIC_AGENT_FILTERING_PREFIXES,
          value: "myapp.",
        }),
      ],
    }),
  }),
})
p api_instance.create_agent_filtering_rule(body)
