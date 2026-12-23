# Replace an Agent filtering rule returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.update_agent_filtering_rule_entries".to_sym] = true
end
api_instance = DatadogAPIClient::V2::MetricsFilteringAPI.new

body = DatadogAPIClient::V2::MetricAgentFilteringRuleReplaceRequest.new({
  data: DatadogAPIClient::V2::MetricAgentFilteringRuleReplaceData.new({
    type: DatadogAPIClient::V2::MetricAgentFilteringRuleType::METRIC_AGENT_FILTERING_RULES,
    id: "abc",
    attributes: DatadogAPIClient::V2::MetricAgentFilteringRuleReplaceAttributes.new({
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
p api_instance.update_agent_filtering_rule_entries("id", body)
