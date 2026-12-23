# Update an incident timestamp override returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.update_timestamp_override".to_sym] = true
end
api_instance = DatadogAPIClient::V2::IncidentsAPI.new

body = DatadogAPIClient::V2::IncidentTimestampOverridePatchRequest.new({
  data: DatadogAPIClient::V2::IncidentTimestampOverridePatchDataRequest.new({
    id: "00000000-0000-0000-0000-000000000000",
    type: DatadogAPIClient::V2::IncidentTimestampOverrideType::INCIDENTS_TIMESTAMP_OVERRIDES,
    attributes: DatadogAPIClient::V2::IncidentTimestampOverridePatchDataAttributesRequest.new({
      timestamp_value: "2024-01-01T10:00:00.000Z",
    }),
  }),
})
p api_instance.update_timestamp_override("incident_id", "9b1deb4d-3b7d-4bad-9bdd-2b0d7b3dcb6d", body)
