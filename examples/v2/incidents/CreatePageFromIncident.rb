# Create a page from an incident returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.create_page_from_incident".to_sym] = true
end
api_instance = DatadogAPIClient::V2::IncidentsAPI.new

body = DatadogAPIClient::V2::IncidentCreatePageFromIncidentRequest.new({
  data: DatadogAPIClient::V2::IncidentCreatePageFromIncidentDataRequest.new({
    type: DatadogAPIClient::V2::IncidentCreatePageFromIncidentType::PAGE,
    attributes: DatadogAPIClient::V2::IncidentCreatePageFromIncidentDataAttributesRequest.new({
      incident_public_id: "12345",
      title: "Production outage - SEV-1",
      description: "A critical incident affecting production systems.",
      services: [
        "web-store",
        "checkout",
      ],
      tags: [
        "env:prod",
      ],
      target: DatadogAPIClient::V2::IncidentPageTarget.new({
        type: DatadogAPIClient::V2::IncidentPageTargetType::TEAM_UUID,
        identifier: "my-team-handle",
      }),
      role: DatadogAPIClient::V2::IncidentPageRoleReference.new({
        type: DatadogAPIClient::V2::IncidentPageRoleType::INCIDENT_USER_DEFINED_ROLES,
        id: "00000000-0000-0000-0000-000000000000",
      }),
    }),
  }),
})
p api_instance.create_page_from_incident("incident_id", body)
