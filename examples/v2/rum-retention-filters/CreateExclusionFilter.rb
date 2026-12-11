# Create a RUM exclusion filter returns "Created" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
end
api_instance = DatadogAPIClient::V2::RUMRetentionFiltersAPI.new

body = DatadogAPIClient::V2::RUMExclusionFilterCreateRequest.new({
  data: DatadogAPIClient::V2::RUMExclusionFilterCreateData.new({
    type: DatadogAPIClient::V2::RUMExclusionFilterType::EXCLUSION_FILTERS,
    attributes: DatadogAPIClient::V2::RUMExclusionFilterCreateAttributes.new({
      name: "Example-RUM-Retention-Filter",
      enabled: true,
      event_type: DatadogAPIClient::V2::RUMExclusionFilterEventType::ERROR,
      query: "@error.message:*extension*",
    }),
  }),
})
p api_instance.create_exclusion_filter("a33671aa-24fd-4dcd-ba4b-5bbdbafe7690", body)
