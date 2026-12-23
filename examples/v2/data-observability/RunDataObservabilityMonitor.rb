# Run a data observability monitor returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.run_data_observability_monitor".to_sym] = true
end
api_instance = DatadogAPIClient::V2::DataObservabilityAPI.new
p api_instance.run_data_observability_monitor(9223372036854775807)
