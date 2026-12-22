# Update a signal grouping strategy configuration returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.update_signal_grouping_strategy_configuration".to_sym] = true
end
api_instance = DatadogAPIClient::V2::SecurityMonitoringAPI.new

body = DatadogAPIClient::V2::SignalGroupingStrategyConfigurationUpdateRequest.new({
  data: DatadogAPIClient::V2::SignalGroupingStrategyConfigurationUpdateData.new({
    id: "repeated_detection",
    type: DatadogAPIClient::V2::SignalGroupingStrategiesConfigurationType::SIGNAL_GROUPING_STRATEGIES_CONFIGURATION,
    attributes: DatadogAPIClient::V2::SignalGroupingStrategyConfigurationUpdateAttributes.new({
      values: DatadogAPIClient::V2::SignalGroupingJSONObject.new({}),
    }),
  }),
})
p api_instance.update_signal_grouping_strategy_configuration("repeated_detection", body)
