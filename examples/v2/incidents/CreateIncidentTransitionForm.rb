# Create an incident transition form returns "Created" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.create_incident_transition_form".to_sym] = true
end
api_instance = DatadogAPIClient::V2::IncidentsAPI.new

body = DatadogAPIClient::V2::IncidentTransitionFormRequest.new({
  data: DatadogAPIClient::V2::IncidentTransitionFormDataRequest.new({
    type: DatadogAPIClient::V2::IncidentTransitionFormType::TRANSITION_FORMS,
    attributes: DatadogAPIClient::V2::IncidentTransitionFormDataAttributesRequest.new({
      incident_state: "resolved",
      elements: [
        DatadogAPIClient::V2::IncidentTransitionFormElement.new({
          element_type: DatadogAPIClient::V2::IncidentTransitionFormElementType::USER_DEFINED_FIELD,
          object_id: "00000000-0000-0000-0000-000000000003",
          required: true,
        }),
      ],
    }),
    relationships: DatadogAPIClient::V2::IncidentTransitionFormRelationshipsRequest.new({
      incident_type: DatadogAPIClient::V2::IncidentTransitionFormIncidentTypeRelationship.new({
        data: DatadogAPIClient::V2::IncidentTransitionFormIncidentTypeRelationshipData.new({
          id: "00000000-0000-0000-0000-000000000001",
          type: DatadogAPIClient::V2::IncidentTypeType::INCIDENT_TYPES,
        }),
      }),
    }),
  }),
})
p api_instance.create_incident_transition_form(body)
