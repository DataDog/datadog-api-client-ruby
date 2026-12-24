# Create an incident status returns "Created" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.create_incident_status".to_sym] = true
end
api_instance = DatadogAPIClient::V2::IncidentsAPI.new

# there is a valid "incident_type" in the system
INCIDENT_TYPE_DATA_ID = ENV["INCIDENT_TYPE_DATA_ID"]

body = DatadogAPIClient::V2::IncidentStatusRequest.new({
  data: DatadogAPIClient::V2::IncidentStatusDataRequest.new({
    type: DatadogAPIClient::V2::IncidentStatusType::INCIDENT_STATUSES,
    attributes: DatadogAPIClient::V2::IncidentStatusDataAttributesRequest.new({
      name: "Example-Incident",
      description: "The team is investigating the cause of the incident.",
      color: DatadogAPIClient::V2::IncidentStatusColor::RED,
      category: DatadogAPIClient::V2::IncidentStatusCategory::LIVE,
      is_default: false,
      enabled: true,
    }),
    relationships: DatadogAPIClient::V2::IncidentStatusRelationshipsRequest.new({
      incident_type: DatadogAPIClient::V2::IncidentStatusIncidentTypeRelationship.new({
        data: DatadogAPIClient::V2::IncidentStatusIncidentTypeRelationshipData.new({
          id: INCIDENT_TYPE_DATA_ID,
          type: DatadogAPIClient::V2::IncidentTypeType::INCIDENT_TYPES,
        }),
      }),
    }),
  }),
})
p api_instance.create_incident_status(body)
