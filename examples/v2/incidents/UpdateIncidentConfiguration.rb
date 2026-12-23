# Update an incident configuration returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.update_incident_configuration".to_sym] = true
end
api_instance = DatadogAPIClient::V2::IncidentsAPI.new

body = DatadogAPIClient::V2::IncidentConfigurationPatchRequest.new({
  data: DatadogAPIClient::V2::IncidentConfigurationPatchDataRequest.new({
    id: "00000000-0000-0000-0000-000000000000",
    type: DatadogAPIClient::V2::IncidentConfigurationType::INCIDENTS_CONFIGURATIONS,
    attributes: DatadogAPIClient::V2::IncidentConfigurationPatchDataAttributesRequest.new({
      include_in_search: true,
      include_in_analytics: true,
      execute_integrations: true,
      execute_notification_rules: true,
    }),
  }),
})
p api_instance.update_incident_configuration("incident_id", body)
