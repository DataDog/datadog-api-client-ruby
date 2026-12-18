# Update an access scope returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.update_fleet_access_scope_v2".to_sym] = true
end
api_instance = DatadogAPIClient::V2::FleetAutomationAPI.new

# there is a valid "fleet_access_scope" in the system
FLEET_ACCESS_SCOPE_ID = ENV["FLEET_ACCESS_SCOPE_ID"]

body = DatadogAPIClient::V2::FleetAccessScopeUpdateRequest.new({
  data: DatadogAPIClient::V2::FleetAccessScopeUpdateData.new({
    attributes: DatadogAPIClient::V2::FleetAccessScopeUpdateAttributes.new({
      features: DatadogAPIClient::V2::FleetAccessScopeFeatures.new({
        configure: true,
      }),
    }),
    type: DatadogAPIClient::V2::FleetAccessScopeType::ACCESS_SCOPE,
  }),
})
p api_instance.update_fleet_access_scope_v2(FLEET_ACCESS_SCOPE_ID, body)
