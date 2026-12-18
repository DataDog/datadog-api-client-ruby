# Update a RUM exclusion filter returns "Updated" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
end
api_instance = DatadogAPIClient::V2::RUMRetentionFiltersAPI.new

# there is a valid "rum_exclusion_filter" in the system
RUM_EXCLUSION_FILTER_DATA_ID = ENV["RUM_EXCLUSION_FILTER_DATA_ID"]

body = DatadogAPIClient::V2::RUMExclusionFilterUpdateRequest.new({
  data: DatadogAPIClient::V2::RUMExclusionFilterUpdateData.new({
    id: RUM_EXCLUSION_FILTER_DATA_ID,
    type: DatadogAPIClient::V2::RUMExclusionFilterType::EXCLUSION_FILTERS,
    attributes: DatadogAPIClient::V2::RUMExclusionFilterUpdateAttributes.new({
      enabled: false,
      name: "Example-RUM-Retention-Filter-updated",
    }),
  }),
})
p api_instance.update_exclusion_filter("15941ba1-e256-4701-9443-96c824b13e88", RUM_EXCLUSION_FILTER_DATA_ID, body)
