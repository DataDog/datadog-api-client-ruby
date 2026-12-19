# Disable percentile aggregations returns "No Content" response

require "datadog_api_client"
api_instance = DatadogAPIClient::V2::MetricsAPI.new
api_instance.delete_metric_percentile_aggregations("metric_name")
