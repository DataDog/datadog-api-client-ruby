# Update Bits Security Analyst settings returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.update_security_agent_settings".to_sym] = true
end
api_instance = DatadogAPIClient::V2::BitsSecurityAnalystAPI.new

body = DatadogAPIClient::V2::SecurityAgentSettingsUpdateRequest.new({
  data: DatadogAPIClient::V2::SecurityAgentSettingsUpdateData.new({
    attributes: DatadogAPIClient::V2::SecurityAgentSettingsUpdateAttributes.new({
      activated: true,
      benign_noise_threshold: 30,
      filter_query: "env:prod",
      grouping_settings: DatadogAPIClient::V2::SecurityAgentGroupingSettings.new({
        strategies: [
          DatadogAPIClient::V2::SecurityAgentGroupingStrategy.new({
            on_match: DatadogAPIClient::V2::SecurityAgentGroupingOnMatch.new({
              action: DatadogAPIClient::V2::SecurityAgentGroupingAction::DEDUPE,
            }),
            strategy_id: "strat-abc-123",
          }),
        ],
        version: DatadogAPIClient::V2::SecurityAgentGroupingSettingsVersion::ONE,
      }),
      is_standalone: false,
      min_filtered_pct: 5,
      min_severity: 2,
    }),
    type: DatadogAPIClient::V2::SecurityAgentSettingsType::SECURITY_AGENT_SETTINGS,
  }),
})
p api_instance.update_security_agent_settings(body)
