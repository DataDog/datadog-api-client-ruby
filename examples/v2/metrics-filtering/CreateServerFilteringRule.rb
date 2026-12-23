# Create a Server filtering rule returns "Created" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.create_server_filtering_rule".to_sym] = true
end
api_instance = DatadogAPIClient::V2::MetricsFilteringAPI.new

body = DatadogAPIClient::V2::MetricServerFilteringRuleCreateRequest.new({
  data: DatadogAPIClient::V2::MetricServerFilteringRuleCreateData.new({
    type: DatadogAPIClient::V2::MetricServerFilteringRuleType::METRIC_SERVER_FILTERING_RULES,
    attributes: DatadogAPIClient::V2::MetricServerFilteringRuleCreateAttributes.new({
      name: "my-rule",
      entries: [
        DatadogAPIClient::V2::MetricServerFilteringEntryInput.new({
          type: DatadogAPIClient::V2::MetricServerFilteringEntryType::METRIC_SERVER_FILTERING_PREFIXES,
          value: "myapp.",
        }),
      ],
    }),
  }),
})
p api_instance.create_server_filtering_rule(body)
