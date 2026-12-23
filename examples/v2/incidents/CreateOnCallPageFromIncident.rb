# Create an on-call page from an incident returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.create_on_call_page_from_incident".to_sym] = true
end
api_instance = DatadogAPIClient::V2::IncidentsAPI.new

body = DatadogAPIClient::V2::IncidentCreateOnCallPageRequest.new({
  data: DatadogAPIClient::V2::IncidentCreateOnCallPageDataRequest.new({
    type: DatadogAPIClient::V2::IncidentCreatePageFromIncidentType::PAGE,
    attributes: DatadogAPIClient::V2::IncidentCreateOnCallPageDataAttributesRequest.new({
      title: "Production outage - SEV-1",
      description: "A critical incident affecting production systems.",
      services: [
        "web-store",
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
p api_instance.create_on_call_page_from_incident("incident_id", body)
