# Update a tag aggregation rule returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.update_tag_aggregation_rule".to_sym] = true
end
api_instance = DatadogAPIClient::V2::MetricsAPI.new

body = DatadogAPIClient::V2::MetricTagAggregationRuleUpdateRequest.new({
  data: DatadogAPIClient::V2::MetricTagAggregationRuleUpdateData.new({
    type: DatadogAPIClient::V2::MetricTagAggregationRuleType::METRIC_TAG_AGGREGATION_RULES,
    id: "abc",
    attributes: DatadogAPIClient::V2::MetricTagAggregationRuleUpdateAttributes.new({
      rule_name: "my-rule",
      metrics_to_add: [
        "my.metric",
      ],
      metrics_to_remove: [
        "my.other.metric",
      ],
    }),
  }),
})
p api_instance.update_tag_aggregation_rule("id", body)
