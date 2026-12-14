# Create an On-Call configuration policy returns "Created" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.create_on_call_configuration_policy".to_sym] = true
end
api_instance = DatadogAPIClient::V2::OnCallAPI.new

body = DatadogAPIClient::V2::ConfigurationPolicyCreateRequest.new({
  data: DatadogAPIClient::V2::ConfigurationPolicyCreateRequestData.new({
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
p api_instance.create_on_call_configuration_policy(body)
