# Get a signal grouping strategy returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.get_signal_grouping_strategy".to_sym] = true
end
api_instance = DatadogAPIClient::V2::SecurityMonitoringAPI.new

# there is a valid "signal_grouping_strategy" in the system
SIGNAL_GROUPING_STRATEGY_DATA_ID = ENV["SIGNAL_GROUPING_STRATEGY_DATA_ID"]
p api_instance.get_signal_grouping_strategy(SIGNAL_GROUPING_STRATEGY_DATA_ID)
