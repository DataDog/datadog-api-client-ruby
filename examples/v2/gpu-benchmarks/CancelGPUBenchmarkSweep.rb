# Cancel a GPU benchmark sweep returns "Accepted" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.cancel_gpu_benchmark_sweep".to_sym] = true
end
api_instance = DatadogAPIClient::V2::GPUBenchmarksAPI.new
p api_instance.cancel_gpu_benchmark_sweep("9b1deb4d-3b7d-4bad-9bdd-2b0d7b3dcb6d")
