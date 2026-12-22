# Create a user-defined signal grouping strategy returns "Created" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.create_signal_grouping_strategy".to_sym] = true
end
api_instance = DatadogAPIClient::V2::SecurityMonitoringAPI.new

body = DatadogAPIClient::V2::SignalGroupingStrategyCreateRequest.new({
  data: DatadogAPIClient::V2::SignalGroupingStrategyCreateData.new({
    attributes: DatadogAPIClient::V2::SignalGroupingStrategyCreateAttributes.new({
      description: "Groups security signals about the same user.",
      name: "Example-Security-Monitoring",
      spec: DatadogAPIClient::V2::SignalGroupingStrategySpec.new({
        condition: "user",
        key_parts: [
          DatadogAPIClient::V2::SignalGroupingStrategySpecKeyPart.new({
            name: "user",
            source_attributes: [
              "@usr.id",
            ],
          }),
        ],
        related: DatadogAPIClient::V2::SignalGroupingRelatedSignals.new({
          lookback: 86400,
          query: "*",
        }),
        triggering: DatadogAPIClient::V2::SignalGroupingSignalSelection.new({
          query: "@workflow.rule.type:log_detection",
        }),
      }),
      strategy_type: DatadogAPIClient::V2::SignalGroupingUserDefinedStrategyType::USER_DEFINED,
    }),
    type: DatadogAPIClient::V2::SignalGroupingStrategiesType::SIGNAL_GROUPING_STRATEGIES,
  }),
})
p api_instance.create_signal_grouping_strategy(body)
