# Update an incident Google Meet configuration returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.update_incident_google_meet_configuration".to_sym] = true
end
api_instance = DatadogAPIClient::V2::IncidentsAPI.new

body = DatadogAPIClient::V2::IncidentGoogleMeetConfigurationPatchRequest.new({
  data: DatadogAPIClient::V2::IncidentGoogleMeetConfigurationPatchDataRequest.new({
    id: "00000000-0000-0000-0000-000000000000",
    type: DatadogAPIClient::V2::IncidentGoogleMeetConfigurationType::GOOGLE_MEET_CONFIGURATIONS,
    attributes: DatadogAPIClient::V2::IncidentGoogleMeetConfigurationPatchDataAttributesRequest.new({
      allow_manual_meeting_creation: true,
      auto_summarize: false,
    }),
  }),
})
p api_instance.update_incident_google_meet_configuration("9b1deb4d-3b7d-4bad-9bdd-2b0d7b3dcb6d", body)
