# Create a configuration policy returns "Created" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.create_fleet_config_policy_v2".to_sym] = true
end
api_instance = DatadogAPIClient::V2::FleetAutomationAPI.new

body = DatadogAPIClient::V2::FleetConfigPolicyV2CreateRequest.new({
  data: DatadogAPIClient::V2::FleetConfigPolicyV2CreateData.new({
    attributes: DatadogAPIClient::V2::FleetConfigPolicyV2CreateAttributes.new({
      config_operations: '[{"file_op":"merge-patch","file_path":"/datadog.yaml","patch":{"tags":["env:prod"]}}]',
      description: "Configuration policy created by BDD test",
      name: "Test Example-Fleet-Automation policy",
      query: "env:prod AND service:example-fleet-automation",
      status: DatadogAPIClient::V2::FleetConfigPolicyV2Status::INACTIVE,
      tags: [
        "team:fleet",
      ],
    }),
    type: DatadogAPIClient::V2::FleetConfigPolicyV2ResourceType::CONFIG_POLICY,
  }),
})
p api_instance.create_fleet_config_policy_v2(body)
