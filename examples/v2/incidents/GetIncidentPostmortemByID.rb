# Get incident postmortem by ID returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.get_incident_postmortem_by_id".to_sym] = true
end
api_instance = DatadogAPIClient::V2::IncidentsAPI.new

# there is a valid "incident_postmortem" in the system
INCIDENT_POSTMORTEM_DATA_ID = ENV["INCIDENT_POSTMORTEM_DATA_ID"]
p api_instance.get_incident_postmortem_by_id(INCIDENT_POSTMORTEM_DATA_ID)
