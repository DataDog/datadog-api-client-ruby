# Create incident postmortem returns "Created" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.create_incident_postmortem".to_sym] = true
end
api_instance = DatadogAPIClient::V2::IncidentsAPI.new

# there is a valid "incident" in the system
INCIDENT_DATA_ID = ENV["INCIDENT_DATA_ID"]

body = DatadogAPIClient::V2::IncidentPostmortemCreateRequest.new({
  data: DatadogAPIClient::V2::IncidentPostmortemCreateData.new({
    type: DatadogAPIClient::V2::IncidentPostmortemType::INCIDENT_POSTMORTEMS,
    attributes: DatadogAPIClient::V2::IncidentPostmortemCreateAttributes.new({
      title: "Example-Incident",
      document_url: "https://docs.google.com/document/d/ExampleIncident",
    }),
  }),
})
p api_instance.create_incident_postmortem(INCIDENT_DATA_ID, body)
