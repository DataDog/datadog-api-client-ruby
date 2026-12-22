# Update a user-defined signal grouping strategy returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.update_signal_grouping_strategy".to_sym] = true
end
api_instance = DatadogAPIClient::V2::SecurityMonitoringAPI.new

# there is a valid "signal_grouping_strategy" in the system
SIGNAL_GROUPING_STRATEGY_DATA_ATTRIBUTES_VERSION = ENV["SIGNAL_GROUPING_STRATEGY_DATA_ATTRIBUTES_VERSION"]
SIGNAL_GROUPING_STRATEGY_DATA_ID = ENV["SIGNAL_GROUPING_STRATEGY_DATA_ID"]

body = DatadogAPIClient::V2::SignalGroupingStrategyUpdateRequest.new({
  data: DatadogAPIClient::V2::SignalGroupingStrategyUpdateData.new({
    attributes: DatadogAPIClient::V2::SignalGroupingStrategyUpdateAttributes.new({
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
      version: SIGNAL_GROUPING_STRATEGY_DATA_ATTRIBUTES_VERSION.to_i,
    }),
    id: SIGNAL_GROUPING_STRATEGY_DATA_ID,
    type: DatadogAPIClient::V2::SignalGroupingStrategiesType::SIGNAL_GROUPING_STRATEGIES,
  }),
})
p api_instance.update_signal_grouping_strategy(SIGNAL_GROUPING_STRATEGY_DATA_ID, body)
