# Create an incident configuration returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.create_incident_configuration".to_sym] = true
end
api_instance = DatadogAPIClient::V2::IncidentsAPI.new

body = DatadogAPIClient::V2::IncidentConfigurationRequest.new({
  data: DatadogAPIClient::V2::IncidentConfigurationDataRequest.new({
    type: DatadogAPIClient::V2::IncidentConfigurationType::INCIDENTS_CONFIGURATIONS,
    attributes: DatadogAPIClient::V2::IncidentConfigurationDataAttributesRequest.new({
      include_in_search: true,
      include_in_analytics: true,
      execute_integrations: true,
      execute_notification_rules: true,
    }),
  }),
})
p api_instance.create_incident_configuration("incident_id", body)
