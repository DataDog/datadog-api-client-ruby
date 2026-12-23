# Link a page to an incident returns "Created" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.link_page_to_incident".to_sym] = true
end
api_instance = DatadogAPIClient::V2::IncidentsAPI.new

body = DatadogAPIClient::V2::IncidentOnCallPageLinkRequest.new({
  data: DatadogAPIClient::V2::IncidentOnCallPageDataRequest.new({
    id: "PAGE-12345",
    type: DatadogAPIClient::V2::IncidentOnCallPageType::PAGE,
    attributes: DatadogAPIClient::V2::IncidentOnCallPageDataAttributesRequest.new({
      key: "PAGE-12345",
      team_id: "team-abc-123",
      page_target: DatadogAPIClient::V2::IncidentOnCallPageTarget.new({
        type: "team_handle",
        identifier: "my-oncall-team",
      }),
    }),
  }),
})
p api_instance.link_page_to_incident("incident_id", body)
