# Update a RUM exclusion filter returns "Updated" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
end
api_instance = DatadogAPIClient::V2::RumRetentionFiltersAPI.new

# there is a valid "rum_application" in the system
RUM_APPLICATION_DATA_ID = ENV["RUM_APPLICATION_DATA_ID"]

# there is a valid "rum_exclusion_filter" in the system
RUM_EXCLUSION_FILTER_DATA_ID = ENV["RUM_EXCLUSION_FILTER_DATA_ID"]

body = DatadogAPIClient::V2::RumExclusionFilterUpdateRequest.new({
  data: DatadogAPIClient::V2::RumExclusionFilterUpdateData.new({
    id: RUM_EXCLUSION_FILTER_DATA_ID,
    type: DatadogAPIClient::V2::RumExclusionFilterType::EXCLUSION_FILTERS,
    attributes: DatadogAPIClient::V2::RumExclusionFilterUpdateAttributes.new({
      enabled: false,
      name: "Example-Rum-Retention-Filter-updated",
    }),
  }),
})
p api_instance.update_exclusion_filter(RUM_APPLICATION_DATA_ID, RUM_EXCLUSION_FILTER_DATA_ID, body)
