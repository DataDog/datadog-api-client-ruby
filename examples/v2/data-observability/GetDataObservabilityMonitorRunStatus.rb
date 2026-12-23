# Get data observability monitor run status returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.get_data_observability_monitor_run_status".to_sym] = true
end
api_instance = DatadogAPIClient::V2::DataObservabilityAPI.new
p api_instance.get_data_observability_monitor_run_status("run_id")
