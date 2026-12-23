# Create an incident timestamp override returns "Created" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.create_timestamp_override".to_sym] = true
end
api_instance = DatadogAPIClient::V2::IncidentsAPI.new

body = DatadogAPIClient::V2::IncidentTimestampOverrideRequest.new({
  data: DatadogAPIClient::V2::IncidentTimestampOverrideDataRequest.new({
    type: DatadogAPIClient::V2::IncidentTimestampOverrideType::INCIDENTS_TIMESTAMP_OVERRIDES,
    attributes: DatadogAPIClient::V2::IncidentTimestampOverrideDataAttributesRequest.new({
      timestamp_type: DatadogAPIClient::V2::IncidentTimestampType::DETECTED,
      timestamp_value: "2024-01-01T10:00:00.000Z",
    }),
  }),
})
p api_instance.create_timestamp_override("incident_id", body)
