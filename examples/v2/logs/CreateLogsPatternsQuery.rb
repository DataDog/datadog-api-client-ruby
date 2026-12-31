# Start a logs patterns query returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.create_logs_patterns_query".to_sym] = true
end
api_instance = DatadogAPIClient::V2::LogsAPI.new

body = DatadogAPIClient::V2::LogsPatternsQueryRequest.new({
  data: DatadogAPIClient::V2::LogsPatternsQueryRequestData.new({
    type: DatadogAPIClient::V2::LogsPatternsQueryType::LOGS_PATTERNS_QUERY,
    attributes: DatadogAPIClient::V2::LogsPatternsQueryRequestAttributes.new({
      filter: DatadogAPIClient::V2::LogsQueryFilter.new({
        query: "service:web-api AND @http.status_code:[200 TO 299]",
        indexes: [
          "main",
          "web",
        ],
        from: "now-15m",
        to: "now",
        storage_tier: DatadogAPIClient::V2::LogsStorageTier::INDEXES,
      }),
      pattern_field: "message",
      group_by: [
        "service",
        "status",
      ],
      options: DatadogAPIClient::V2::LogsPatternsQueryOptions.new({
        sample_size: 10000,
        samples_per_pattern: 5,
        time_buckets: 10,
        scaled: true,
        ignore_empty_values: true,
        timezone: "UTC",
      }),
    }),
  }),
})
p api_instance.create_logs_patterns_query(body)
