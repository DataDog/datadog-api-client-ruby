# Create an incident Google Meet configuration returns "Created" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.create_incident_google_meet_configuration".to_sym] = true
end
api_instance = DatadogAPIClient::V2::IncidentsAPI.new

body = DatadogAPIClient::V2::IncidentGoogleMeetConfigurationRequest.new({
  data: DatadogAPIClient::V2::IncidentGoogleMeetConfigurationDataRequest.new({
    type: DatadogAPIClient::V2::IncidentGoogleMeetConfigurationType::GOOGLE_MEET_CONFIGURATIONS,
    attributes: DatadogAPIClient::V2::IncidentGoogleMeetConfigurationDataAttributesRequest.new({
      allow_manual_meeting_creation: true,
      auto_summarize: false,
    }),
    relationships: DatadogAPIClient::V2::IncidentGoogleMeetConfigurationRelationshipsRequest.new({
      incident_type: DatadogAPIClient::V2::RelationshipToIncidentType.new({
        data: DatadogAPIClient::V2::RelationshipToIncidentTypeData.new({
          id: "00000000-0000-0000-0000-000000000000",
          type: DatadogAPIClient::V2::IncidentTypeType::INCIDENT_TYPES,
        }),
      }),
    }),
  }),
})
p api_instance.create_incident_google_meet_configuration(body)
