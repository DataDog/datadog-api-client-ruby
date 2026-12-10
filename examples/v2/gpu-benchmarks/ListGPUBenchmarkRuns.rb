# List the runs of a GPU benchmark returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.list_gpu_benchmark_runs".to_sym] = true
end
api_instance = DatadogAPIClient::V2::GPUBenchmarksAPI.new

# there is a valid "gpu_benchmark" in the system
GPU_BENCHMARK_DATA_ID = ENV["GPU_BENCHMARK_DATA_ID"]
p api_instance.list_gpu_benchmark_runs(GPU_BENCHMARK_DATA_ID)
