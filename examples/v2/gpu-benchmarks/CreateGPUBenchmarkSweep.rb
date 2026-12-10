# Start a GPU benchmark sweep returns "Accepted" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.create_gpu_benchmark_sweep".to_sym] = true
end
api_instance = DatadogAPIClient::V2::GPUBenchmarksAPI.new

body = DatadogAPIClient::V2::GpuBenchmarkSweepCreateRequest.new({
  data: DatadogAPIClient::V2::GpuBenchmarkSweepCreateData.new({
    attributes: DatadogAPIClient::V2::GpuBenchmarkSweepCreateAttributes.new({
      concurrency_levels: [
        1,
        2,
        4,
        8,
        16,
        32,
        64,
      ],
      goodput_threshold: 0.95,
      kind: DatadogAPIClient::V2::GpuBenchmarkSweepKind::SEARCH,
      max_concurrency: 64,
      min_concurrency: 1,
    }),
    type: DatadogAPIClient::V2::GpuBenchmarkSweepType::GPU_BENCHMARK_SWEEPS,
  }),
})
p api_instance.create_gpu_benchmark_sweep("9b1deb4d-3b7d-4bad-9bdd-2b0d7b3dcb6d", body)
