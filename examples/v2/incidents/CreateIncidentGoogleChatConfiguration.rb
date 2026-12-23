# Create an incident Google Chat configuration returns "Created" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.create_incident_google_chat_configuration".to_sym] = true
end
api_instance = DatadogAPIClient::V2::IncidentsAPI.new

body = DatadogAPIClient::V2::IncidentGoogleChatConfigurationRequest.new({
  data: DatadogAPIClient::V2::IncidentGoogleChatConfigurationDataRequest.new({
    type: DatadogAPIClient::V2::IncidentGoogleChatConfigurationType::GOOGLE_CHAT_CONFIGURATIONS,
    attributes: DatadogAPIClient::V2::IncidentGoogleChatConfigurationDataAttributesRequest.new({
      domain_id: "my-domain",
      space_name_template: "{{incident.title}}",
      space_time_zone: "America/New_York",
      space_target_audience_id: "123456789",
    }),
    relationships: DatadogAPIClient::V2::IncidentGoogleChatConfigurationRelationshipsRequest.new({
      incident_type: DatadogAPIClient::V2::RelationshipToIncidentType.new({
        data: DatadogAPIClient::V2::RelationshipToIncidentTypeData.new({
          id: "00000000-0000-0000-0000-000000000000",
          type: DatadogAPIClient::V2::IncidentTypeType::INCIDENT_TYPES,
        }),
      }),
    }),
  }),
})
p api_instance.create_incident_google_chat_configuration(body)
