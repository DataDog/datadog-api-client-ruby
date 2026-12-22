# Create an access scope returns "Created" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.create_fleet_access_scope_v2".to_sym] = true
end
api_instance = DatadogAPIClient::V2::FleetAutomationAPI.new

body = DatadogAPIClient::V2::FleetAccessScopeCreateRequest.new({
  data: DatadogAPIClient::V2::FleetAccessScopeCreateData.new({
    attributes: DatadogAPIClient::V2::FleetAccessScopeCreateAttributes.new({
      description: "Test Example-Fleet-Automation scope",
      features: DatadogAPIClient::V2::FleetAccessScopeFeatures.new({
        configure: false,
        upgrade: true,
      }),
      query: "env:prod AND service:example-fleet-automation",
    }),
    type: DatadogAPIClient::V2::FleetAccessScopeType::ACCESS_SCOPE,
  }),
})
p api_instance.create_fleet_access_scope_v2(body)
