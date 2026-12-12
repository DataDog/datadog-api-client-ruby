# Create or update a RUM retention quota config returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
end
api_instance = DatadogAPIClient::V2::RUMRetentionQuotasAPI.new

# there is a valid "rum_application" in the system
RUM_APPLICATION_DATA_ID = ENV["RUM_APPLICATION_DATA_ID"]

body = DatadogAPIClient::V2::RUMRetentionQuotaConfigUpdateRequest.new({
  data: DatadogAPIClient::V2::RUMRetentionQuotaConfigUpdateData.new({
    attributes: DatadogAPIClient::V2::RUMRetentionQuotaConfigUpdateAttributes.new({
      custom: DatadogAPIClient::V2::RUMRetentionQuotaCustomConfig.new({
        daily_reset_time: "08:00",
        daily_reset_timezone: "+09:00",
        quota_reached_action: DatadogAPIClient::V2::RUMRetentionQuotaReachedAction::STOP,
        session_limit: 1000000,
        window_type: DatadogAPIClient::V2::RUMRetentionQuotaWindowType::DAILY,
      }),
      mode: DatadogAPIClient::V2::RUMRetentionQuotaMode::CUSTOM,
    }),
    id: RUM_APPLICATION_DATA_ID,
    type: DatadogAPIClient::V2::RUMRetentionQuotaConfigType::RUM_QUOTA_CONFIG,
  }),
})
p api_instance.upsert_rum_quota_config(RUMRetentionQuotaScopeType::APPLICATION, RUM_APPLICATION_DATA_ID, body)
