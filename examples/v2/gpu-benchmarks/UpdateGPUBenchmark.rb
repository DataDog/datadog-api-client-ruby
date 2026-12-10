# Update a GPU benchmark returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.update_gpu_benchmark".to_sym] = true
end
api_instance = DatadogAPIClient::V2::GPUBenchmarksAPI.new

# there is a valid "gpu_benchmark" in the system
GPU_BENCHMARK_DATA_ID = ENV["GPU_BENCHMARK_DATA_ID"]

body = DatadogAPIClient::V2::GpuBenchmarkUpdateRequest.new({
  data: DatadogAPIClient::V2::GpuBenchmarkUpdateData.new({
    id: GPU_BENCHMARK_DATA_ID,
    type: DatadogAPIClient::V2::GpuBenchmarkType::GPU_BENCHMARKS,
    attributes: DatadogAPIClient::V2::GpuBenchmarkUpdateAttributes.new({
      name: "Example-GPU-Benchmark-renamed",
    }),
  }),
})
p api_instance.update_gpu_benchmark(GPU_BENCHMARK_DATA_ID, body)
