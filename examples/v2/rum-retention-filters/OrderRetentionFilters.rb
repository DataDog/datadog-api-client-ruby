# Order RUM retention filters returns "Ordered" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
end
api_instance = DatadogAPIClient::V2::RUMRetentionFiltersAPI.new

# there is a valid "rum_retention_filter" in the system
RUM_RETENTION_FILTER_DATA_ID = ENV["RUM_RETENTION_FILTER_DATA_ID"]

body = DatadogAPIClient::V2::RUMRetentionFiltersOrderRequest.new({
  data: [
    DatadogAPIClient::V2::RUMRetentionFiltersOrderData.new({
      type: DatadogAPIClient::V2::RUMRetentionFilterType::RETENTION_FILTERS,
      id: "default_sessions",
    }),
    DatadogAPIClient::V2::RUMRetentionFiltersOrderData.new({
      type: DatadogAPIClient::V2::RUMRetentionFilterType::RETENTION_FILTERS,
      id: RUM_RETENTION_FILTER_DATA_ID,
    }),
    DatadogAPIClient::V2::RUMRetentionFiltersOrderData.new({
      type: DatadogAPIClient::V2::RUMRetentionFilterType::RETENTION_FILTERS,
      id: "default_errors",
    }),
  ],
})
p api_instance.order_retention_filters("15941ba1-e256-4701-9443-96c824b13e88", body)
