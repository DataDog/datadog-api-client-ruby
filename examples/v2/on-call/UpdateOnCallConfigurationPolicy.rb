# Update an On-Call configuration policy returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.update_on_call_configuration_policy".to_sym] = true
end
api_instance = DatadogAPIClient::V2::OnCallAPI.new

body = DatadogAPIClient::V2::ConfigurationPolicyUpdateRequest.new({
  data: DatadogAPIClient::V2::ConfigurationPolicyUpdateRequestData.new({
    attributes: DatadogAPIClient::V2::ConfigurationPolicyRequestAttributes.new({
      enabled: true,
      enforced: true,
      policy_type: DatadogAPIClient::V2::ConfigurationPolicyPolicyType::NOTIFICATION_PROFILE,
      scope: DatadogAPIClient::V2::ConfigurationPolicyScope.new({
        channel: DatadogAPIClient::V2::ConfigurationPolicyChannel::PUSH,
        max_delay_minutes: 5,
        urgency: DatadogAPIClient::V2::ConfigurationPolicyUrgency::HIGH,
      }),
    }),
    id: "3f2c9c3e-5f5b-4c8f-9a5e-2f0e7b0d1a11",
    relationships: DatadogAPIClient::V2::ConfigurationPolicyRequestRelationships.new({
      teams: DatadogAPIClient::V2::DataRelationshipsTeams.new({
        data: [
          DatadogAPIClient::V2::DataRelationshipsTeamsDataItems.new({
            id: "00000000-da3a-0000-0000-000000000000",
            type: DatadogAPIClient::V2::DataRelationshipsTeamsDataItemsType::TEAMS,
          }),
        ],
      }),
    }),
    type: DatadogAPIClient::V2::ConfigurationPolicyType::CONFIGURATION_POLICIES,
  }),
})
p api_instance.update_on_call_configuration_policy("3f2c9c3e-5f5b-4c8f-9a5e-2f0e7b0d1a11", body)
