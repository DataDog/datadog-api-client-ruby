# Delete an incident status returns "No Content" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.delete_incident_status".to_sym] = true
end
api_instance = DatadogAPIClient::V2::IncidentsAPI.new

# there is a valid "incident_status" in the system
INCIDENT_STATUS_DATA_ID = ENV["INCIDENT_STATUS_DATA_ID"]
api_instance.delete_incident_status(INCIDENT_STATUS_DATA_ID)
