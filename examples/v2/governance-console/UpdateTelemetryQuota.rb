# Update a telemetry quota returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.update_telemetry_quota".to_sym] = true
end
api_instance = DatadogAPIClient::V2::GovernanceConsoleAPI.new

# there is a valid "telemetry_quota" in the system
TELEMETRY_QUOTA_DATA_ID = ENV["TELEMETRY_QUOTA_DATA_ID"]

body = DatadogAPIClient::V2::TelemetryQuotaUpdateRequest.new({
  data: DatadogAPIClient::V2::TelemetryQuotaUpdateData.new({
    id: TELEMETRY_QUOTA_DATA_ID,
    type: DatadogAPIClient::V2::TelemetryQuotaType::TELEMETRY_QUOTA,
    attributes: DatadogAPIClient::V2::TelemetryQuotaUpdateAttributes.new({
      name: "Example-Governance-Console-updated",
      limit: 999999999999,
      notification_thresholds: [
        DatadogAPIClient::V2::TelemetryQuotaNotificationThreshold.new({
          threshold: 75,
          targets: [
            "@test@example.com",
          ],
        }),
      ],
    }),
  }),
})
p api_instance.update_telemetry_quota(TELEMETRY_QUOTA_DATA_ID, body)
