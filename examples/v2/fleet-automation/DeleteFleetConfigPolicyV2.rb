# Delete a configuration policy returns "No Content" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.delete_fleet_config_policy_v2".to_sym] = true
end
api_instance = DatadogAPIClient::V2::FleetAutomationAPI.new

# there is a valid "fleet_config_policy" in the system
FLEET_CONFIG_POLICY_ID = ENV["FLEET_CONFIG_POLICY_ID"]
api_instance.delete_fleet_config_policy_v2(FLEET_CONFIG_POLICY_ID)
