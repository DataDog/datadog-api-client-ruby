# Update an incident transition form returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.update_incident_transition_form".to_sym] = true
end
api_instance = DatadogAPIClient::V2::IncidentsAPI.new

# there is a valid "incident_transition_form" in the system
INCIDENT_TRANSITION_FORM_DATA_ID = ENV["INCIDENT_TRANSITION_FORM_DATA_ID"]

body = DatadogAPIClient::V2::IncidentTransitionFormPatchRequest.new({
  data: DatadogAPIClient::V2::IncidentTransitionFormPatchDataRequest.new({
    id: INCIDENT_TRANSITION_FORM_DATA_ID,
    type: DatadogAPIClient::V2::IncidentTransitionFormType::TRANSITION_FORMS,
    attributes: DatadogAPIClient::V2::IncidentTransitionFormPatchDataAttributesRequest.new({
      elements: [],
    }),
  }),
})
p api_instance.update_incident_transition_form(INCIDENT_TRANSITION_FORM_DATA_ID, body)
