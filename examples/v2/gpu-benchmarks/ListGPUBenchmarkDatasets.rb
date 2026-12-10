# List GPU benchmark datasets returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.list_gpu_benchmark_datasets".to_sym] = true
end
api_instance = DatadogAPIClient::V2::GPUBenchmarksAPI.new
p api_instance.list_gpu_benchmark_datasets()
