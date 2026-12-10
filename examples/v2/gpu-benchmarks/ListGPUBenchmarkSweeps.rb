# List the sweeps of a GPU benchmark returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.list_gpu_benchmark_sweeps".to_sym] = true
end
api_instance = DatadogAPIClient::V2::GPUBenchmarksAPI.new
p api_instance.list_gpu_benchmark_sweeps("9b1deb4d-3b7d-4bad-9bdd-2b0d7b3dcb6d")
