# Get org settings by incident type returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.get_org_settings_by_incident_type".to_sym] = true
end
api_instance = DatadogAPIClient::V2::IncidentsAPI.new
p api_instance.get_org_settings_by_incident_type("9b1deb4d-3b7d-4bad-9bdd-2b0d7b3dcb6d")
