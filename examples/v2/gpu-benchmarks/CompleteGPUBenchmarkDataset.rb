# Complete a GPU benchmark dataset upload returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.complete_gpu_benchmark_dataset".to_sym] = true
end
api_instance = DatadogAPIClient::V2::GPUBenchmarksAPI.new

body = DatadogAPIClient::V2::GpuBenchmarkDatasetCompleteRequest.new({
  data: DatadogAPIClient::V2::GpuBenchmarkDatasetCompleteData.new({
    attributes: DatadogAPIClient::V2::GpuBenchmarkDatasetCompleteAttributes.new({
      part_count: 3,
    }),
    id: "00000000-0000-0000-0000-000000000000",
    type: DatadogAPIClient::V2::GpuBenchmarkDatasetType::GPU_BENCHMARK_DATASETS,
  }),
})
p api_instance.complete_gpu_benchmark_dataset("9b1deb4d-3b7d-4bad-9bdd-2b0d7b3dcb6d", body)
