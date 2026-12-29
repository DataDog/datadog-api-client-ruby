# Update an incident status returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.update_incident_status".to_sym] = true
end
api_instance = DatadogAPIClient::V2::IncidentsAPI.new

# there is a valid "incident_status" in the system
INCIDENT_STATUS_DATA_ID = ENV["INCIDENT_STATUS_DATA_ID"]

body = DatadogAPIClient::V2::IncidentStatusPatchRequest.new({
  data: DatadogAPIClient::V2::IncidentStatusPatchDataRequest.new({
    id: INCIDENT_STATUS_DATA_ID,
    type: DatadogAPIClient::V2::IncidentStatusType::INCIDENT_STATUSES,
    attributes: DatadogAPIClient::V2::IncidentStatusPatchDataAttributesRequest.new({
      description: "The team is investigating the cause of the incident.",
      color: DatadogAPIClient::V2::IncidentStatusColor::ORANGE,
      ordinal: "1.5",
      enabled: true,
    }),
  }),
})
p api_instance.update_incident_status(INCIDENT_STATUS_DATA_ID, body)
