# Update an incident Google Chat configuration returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.update_incident_google_chat_configuration".to_sym] = true
end
api_instance = DatadogAPIClient::V2::IncidentsAPI.new

body = DatadogAPIClient::V2::IncidentGoogleChatConfigurationPatchRequest.new({
  data: DatadogAPIClient::V2::IncidentGoogleChatConfigurationPatchDataRequest.new({
    id: "00000000-0000-0000-0000-000000000000",
    type: DatadogAPIClient::V2::IncidentGoogleChatConfigurationType::GOOGLE_CHAT_CONFIGURATIONS,
    attributes: DatadogAPIClient::V2::IncidentGoogleChatConfigurationPatchDataAttributesRequest.new({
      domain_id: "my-domain",
      space_name_template: "{{incident.title}}",
      space_time_zone: "America/New_York",
      space_target_audience_id: "123456789",
    }),
  }),
})
p api_instance.update_incident_google_chat_configuration("9b1deb4d-3b7d-4bad-9bdd-2b0d7b3dcb6d", body)
