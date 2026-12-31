# Create an APM metric monitor returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
end
api_instance = DatadogAPIClient::V1::MonitorsAPI.new

body = DatadogAPIClient::V1::Monitor.new({
  name: "Example-Monitor",
  type: DatadogAPIClient::V1::MonitorType::APM_METRIC_ALERT,
  query: 'formula("query1").rollup("avg").last("5m") > 0.5',
  message: "APM metric alert triggered",
  tags: [
    "test:examplemonitor",
    "env:ci",
  ],
  options: DatadogAPIClient::V1::MonitorOptions.new({
    thresholds: DatadogAPIClient::V1::MonitorThresholds.new({
      critical: 0.5,
    }),
    variables: [
      DatadogAPIClient::V1::MonitorFormulaAndFunctionApmMetricQueryDefinition.new({
        name: "query1",
        data_source: DatadogAPIClient::V1::MonitorFormulaAndFunctionApmMetricDataSource::APM_METRICS,
        stat: DatadogAPIClient::V1::MonitorFormulaAndFunctionApmMetricStat::LATENCY_P95,
        service: "web-store",
        span_kind: DatadogAPIClient::V1::MonitorFormulaAndFunctionApmMetricSpanKind::SERVER,
        operation_mode: DatadogAPIClient::V1::MonitorFormulaAndFunctionApmMetricOperationMode::UNION,
        group_by: [
          "operation_name",
        ],
        query_filter: "env:prod",
      }),
    ],
  }),
})
p api_instance.create_monitor(body)
