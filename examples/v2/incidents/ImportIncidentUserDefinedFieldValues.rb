# Import incident user-defined field values returns "Created" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.import_incident_user_defined_field_values".to_sym] = true
end
api_instance = DatadogAPIClient::V2::IncidentsAPI.new
opts = {
  column_name: "service",
}
p api_instance.import_incident_user_defined_field_values("00000000-0000-0000-0000-000000000000", File.open("incident-user-defined-field-values.csv", "r"), opts)
