# Get a GPU benchmark dataset returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.get_gpu_benchmark_dataset".to_sym] = true
end
api_instance = DatadogAPIClient::V2::GPUBenchmarksAPI.new

# there is a valid "gpu_benchmark_dataset" in the system
GPU_BENCHMARK_DATASET_DATA_ID = ENV["GPU_BENCHMARK_DATASET_DATA_ID"]
p api_instance.get_gpu_benchmark_dataset(GPU_BENCHMARK_DATASET_DATA_ID)
