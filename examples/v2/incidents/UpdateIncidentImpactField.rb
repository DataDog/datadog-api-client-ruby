# Update an incident impact field returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.update_incident_impact_field".to_sym] = true
end
api_instance = DatadogAPIClient::V2::IncidentsAPI.new

body = DatadogAPIClient::V2::IncidentImpactFieldRequest.new({
  data: DatadogAPIClient::V2::IncidentImpactFieldDataRequest.new({
    type: DatadogAPIClient::V2::IncidentImpactFieldType::IMPACT_FIELDS,
    attributes: DatadogAPIClient::V2::IncidentImpactFieldDataAttributesRequest.new({
      name: "customer_impact_scope",
      display_name: "Customer Impact Scope",
      field_type: DatadogAPIClient::V2::IncidentImpactFieldValueType::DROPDOWN,
      tag_key: "env",
      field_choices: [
        DatadogAPIClient::V2::IncidentImpactFieldChoice.new({
          value: "critical",
          display_name: "Critical",
          description: "Affects all customers",
        }),
      ],
    }),
    relationships: DatadogAPIClient::V2::IncidentImpactFieldRelationshipsRequest.new({
      incident_type: DatadogAPIClient::V2::RelationshipToIncidentType.new({
        data: DatadogAPIClient::V2::RelationshipToIncidentTypeData.new({
          id: "00000000-0000-0000-0000-000000000000",
          type: DatadogAPIClient::V2::IncidentTypeType::INCIDENT_TYPES,
        }),
      }),
    }),
  }),
})
p api_instance.update_incident_impact_field("9b1deb4d-3b7d-4bad-9bdd-2b0d7b3dcb6d", body)
