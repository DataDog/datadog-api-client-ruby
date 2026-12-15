# Update incident postmortem returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.update_incident_postmortem".to_sym] = true
end
api_instance = DatadogAPIClient::V2::IncidentsAPI.new

# there is a valid "incident" in the system
INCIDENT_DATA_ID = ENV["INCIDENT_DATA_ID"]

# there is a valid "incident_postmortem" in the system
INCIDENT_POSTMORTEM_DATA_ID = ENV["INCIDENT_POSTMORTEM_DATA_ID"]

body = DatadogAPIClient::V2::IncidentPostmortemUpdateRequest.new({
  data: DatadogAPIClient::V2::IncidentPostmortemUpdateData.new({
    id: INCIDENT_POSTMORTEM_DATA_ID,
    type: DatadogAPIClient::V2::IncidentPostmortemType::INCIDENT_POSTMORTEMS,
    attributes: DatadogAPIClient::V2::IncidentPostmortemUpdateAttributes.new({
      status: DatadogAPIClient::V2::IncidentPostmortemStatus::COMPLETED,
    }),
  }),
})
p api_instance.update_incident_postmortem(INCIDENT_DATA_ID, body)
