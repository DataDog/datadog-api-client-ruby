# Replace a configuration policy returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.update_fleet_config_policy_v2".to_sym] = true
end
api_instance = DatadogAPIClient::V2::FleetAutomationAPI.new

# there is a valid "fleet_config_policy" in the system
FLEET_CONFIG_POLICY_ID = ENV["FLEET_CONFIG_POLICY_ID"]

body = DatadogAPIClient::V2::FleetConfigPolicyV2UpdateRequest.new({
  data: DatadogAPIClient::V2::FleetConfigPolicyV2UpdateData.new({
    attributes: DatadogAPIClient::V2::FleetConfigPolicyV2UpdateAttributes.new({
      config_operations: '[{"file_op":"merge-patch","file_path":"/datadog.yaml","patch":{"tags":["env:prod","updated:true"]}}]',
      description: "Updated configuration policy",
      name: "Updated Example-Fleet-Automation policy",
      query: "env:prod AND service:example-fleet-automation",
      status: DatadogAPIClient::V2::FleetConfigPolicyV2Status::INACTIVE,
      tags: [
        "team:fleet",
        "updated:true",
      ],
      version: 1,
    }),
    id: FLEET_CONFIG_POLICY_ID,
    type: DatadogAPIClient::V2::FleetConfigPolicyV2ResourceType::CONFIG_POLICY,
  }),
})
p api_instance.update_fleet_config_policy_v2(FLEET_CONFIG_POLICY_ID, body)
