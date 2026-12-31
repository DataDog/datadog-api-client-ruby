# Update percentile aggregations returns "OK" response

require "datadog_api_client"
api_instance = DatadogAPIClient::V2::MetricsAPI.new

body = DatadogAPIClient::V2::MetricPercentileAggregationRequest.new({
  data: DatadogAPIClient::V2::MetricPercentileAggregationRequestData.new({
    attributes: DatadogAPIClient::V2::MetricPercentileAggregationRequestAttributes.new({
      enabled: true,
    }),
    type: DatadogAPIClient::V2::MetricPercentileAggregationType::PERCENTILE_AGGREGATIONS,
  }),
})
p api_instance.update_metric_percentile_aggregations("metric_name", body)
