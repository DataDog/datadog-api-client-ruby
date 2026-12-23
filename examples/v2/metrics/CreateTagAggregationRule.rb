# Create a tag aggregation rule returns "Created" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.create_tag_aggregation_rule".to_sym] = true
end
api_instance = DatadogAPIClient::V2::MetricsAPI.new

body = DatadogAPIClient::V2::MetricTagAggregationRuleCreateRequest.new({
  data: DatadogAPIClient::V2::MetricTagAggregationRuleCreateData.new({
    type: DatadogAPIClient::V2::MetricTagAggregationRuleType::METRIC_TAG_AGGREGATION_RULES,
    attributes: DatadogAPIClient::V2::MetricTagAggregationRuleCreateAttributes.new({
      rule_name: "my-rule",
      metric_names: [
        "my.metric",
      ],
    }),
  }),
})
p api_instance.create_tag_aggregation_rule(body)
