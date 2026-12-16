# Get incident postmortem returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.get_incident_postmortem".to_sym] = true
end
api_instance = DatadogAPIClient::V2::IncidentsAPI.new

# there is a valid "incident" in the system
INCIDENT_DATA_ID = ENV["INCIDENT_DATA_ID"]
opts = {
  include: [
    IncidentPostmortemRelatedObject::INCIDENT,
    IncidentPostmortemRelatedObject::LAST_MODIFIED_BY_USER,
  ],
}
p api_instance.get_incident_postmortem(INCIDENT_DATA_ID, opts)
