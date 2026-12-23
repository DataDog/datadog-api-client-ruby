# Create an incident ServiceNow record returns "Created" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.create_incident_service_now_record".to_sym] = true
end
api_instance = DatadogAPIClient::V2::IncidentsAPI.new

body = DatadogAPIClient::V2::IncidentServiceNowRecordRequest.new({
  data: DatadogAPIClient::V2::IncidentServiceNowRecordDataRequest.new({
    type: DatadogAPIClient::V2::IncidentServiceNowRecordPromptType::INCIDENT_SERVICENOW_RECORD_PROMPT,
    attributes: DatadogAPIClient::V2::IncidentServiceNowRecordDataAttributesRequest.new({
      instance_name: "my-instance",
      assignment_group: "IT Support",
      configuration_item_mapping: "my-service",
      record_id: "abc123def456",
    }),
  }),
})
p api_instance.create_incident_service_now_record("incident_id", body)
