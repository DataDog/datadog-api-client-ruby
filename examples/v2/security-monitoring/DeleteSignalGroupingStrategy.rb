# Delete a user-defined signal grouping strategy returns "No Content" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.delete_signal_grouping_strategy".to_sym] = true
end
api_instance = DatadogAPIClient::V2::SecurityMonitoringAPI.new

# there is a valid "signal_grouping_strategy" in the system
SIGNAL_GROUPING_STRATEGY_DATA_ATTRIBUTES_VERSION = ENV["SIGNAL_GROUPING_STRATEGY_DATA_ATTRIBUTES_VERSION"]
SIGNAL_GROUPING_STRATEGY_DATA_ID = ENV["SIGNAL_GROUPING_STRATEGY_DATA_ID"]
api_instance.delete_signal_grouping_strategy(SIGNAL_GROUPING_STRATEGY_DATA_ID, SIGNAL_GROUPING_STRATEGY_DATA_ATTRIBUTES_VERSION.to_i)
