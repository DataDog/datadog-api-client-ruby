# Reset a signal grouping strategy configuration returns "No Content" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.delete_signal_grouping_strategy_configuration".to_sym] = true
end
api_instance = DatadogAPIClient::V2::SecurityMonitoringAPI.new

# there is a valid "signal_grouping_strategy_configuration" in the system
SIGNAL_GROUPING_STRATEGY_CONFIGURATION_DATA_ATTRIBUTES_VERSION = ENV["SIGNAL_GROUPING_STRATEGY_CONFIGURATION_DATA_ATTRIBUTES_VERSION"]
api_instance.delete_signal_grouping_strategy_configuration("repeated_detection", SIGNAL_GROUPING_STRATEGY_CONFIGURATION_DATA_ATTRIBUTES_VERSION.to_i)
