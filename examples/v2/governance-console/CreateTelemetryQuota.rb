# Create a telemetry quota returns "Created" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.create_telemetry_quota".to_sym] = true
end
api_instance = DatadogAPIClient::V2::GovernanceConsoleAPI.new

body = DatadogAPIClient::V2::TelemetryQuotaCreateRequest.new({
  data: DatadogAPIClient::V2::TelemetryQuotaCreateData.new({
    type: DatadogAPIClient::V2::TelemetryQuotaType::TELEMETRY_QUOTA,
    attributes: DatadogAPIClient::V2::TelemetryQuotaCreateAttributes.new({
      origin: DatadogAPIClient::V2::TelemetryQuotaOrigin::SPANS,
      name: "Example-Governance-Console",
      limit: 1000000000000,
      granularity: DatadogAPIClient::V2::TelemetryQuotaGranularity::MONTHLY,
      enabled: false,
      notification_thresholds: [
        DatadogAPIClient::V2::TelemetryQuotaNotificationThreshold.new({
          threshold: 90,
          targets: [
            "@test@example.com",
          ],
        }),
      ],
    }),
  }),
})
p api_instance.create_telemetry_quota(body)
