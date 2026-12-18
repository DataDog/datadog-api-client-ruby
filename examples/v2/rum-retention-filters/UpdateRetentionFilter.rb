# Update a RUM retention filter returns "Updated" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
end
api_instance = DatadogAPIClient::V2::RUMRetentionFiltersAPI.new

# there is a valid "rum_retention_filter" in the system
RUM_RETENTION_FILTER_DATA_ID = ENV["RUM_RETENTION_FILTER_DATA_ID"]

body = DatadogAPIClient::V2::RUMRetentionFilterUpdateRequest.new({
  data: DatadogAPIClient::V2::RUMRetentionFilterUpdateData.new({
    id: RUM_RETENTION_FILTER_DATA_ID,
    type: DatadogAPIClient::V2::RUMRetentionFilterType::RETENTION_FILTERS,
    attributes: DatadogAPIClient::V2::RUMRetentionFilterUpdateAttributes.new({
      name: "Test updating retention filter",
      event_type: DatadogAPIClient::V2::RUMRetentionFilterEventType::VIEW,
      query: "view_query",
      sample_rate: 100,
      enabled: true,
    }),
  }),
})
p api_instance.update_retention_filter("15941ba1-e256-4701-9443-96c824b13e88", RUM_RETENTION_FILTER_DATA_ID, body)
