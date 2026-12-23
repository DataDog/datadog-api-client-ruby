# Update a Server filtering rule returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.update_server_filtering_rule".to_sym] = true
end
api_instance = DatadogAPIClient::V2::MetricsFilteringAPI.new

body = DatadogAPIClient::V2::MetricServerFilteringRuleUpdateRequest.new({
  data: DatadogAPIClient::V2::MetricServerFilteringRuleUpdateData.new({
    type: DatadogAPIClient::V2::MetricServerFilteringRuleType::METRIC_SERVER_FILTERING_RULES,
    id: "550e8400-e29b-41d4-a716-446655440000",
    attributes: DatadogAPIClient::V2::MetricServerFilteringRuleUpdateAttributes.new({
      name: "my-rule",
      entries_to_add: [
        DatadogAPIClient::V2::MetricServerFilteringEntryInput.new({
          type: DatadogAPIClient::V2::MetricServerFilteringEntryType::METRIC_SERVER_FILTERING_PREFIXES,
          value: "myapp.",
        }),
      ],
      entries_to_remove: [
        DatadogAPIClient::V2::MetricServerFilteringEntryInput.new({
          type: DatadogAPIClient::V2::MetricServerFilteringEntryType::METRIC_SERVER_FILTERING_PREFIXES,
          value: "myapp.",
        }),
      ],
    }),
  }),
})
p api_instance.update_server_filtering_rule("id", body)
