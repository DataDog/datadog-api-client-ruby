# Create a GPU benchmark dataset returns "Created" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.create_gpu_benchmark_dataset".to_sym] = true
end
api_instance = DatadogAPIClient::V2::GPUBenchmarksAPI.new

body = DatadogAPIClient::V2::GpuBenchmarkDatasetCreateRequest.new({
  data: DatadogAPIClient::V2::GpuBenchmarkDatasetCreateData.new({
    attributes: DatadogAPIClient::V2::GpuBenchmarkDatasetCreateAttributes.new({
      format: DatadogAPIClient::V2::GpuBenchmarkDatasetFormat::MOONCAKE_TRACE,
      has_timestamps: true,
      location: DatadogAPIClient::V2::GpuBenchmarkLocation.new({
        orch_cluster_id: "9f2b3c1e-6a2d-4c7e-9a1f-2b3c4d5e6f70",
        type: DatadogAPIClient::V2::GpuBenchmarkLocationType::DATADOG,
      }),
      name: "Production chat traffic",
      volume: DatadogAPIClient::V2::GpuBenchmarkDatasetVolume.new({
        claim_name: "datadog-gpu-benchmark-datasets",
        path: "2026-11/traces.jsonl",
      }),
    }),
    type: DatadogAPIClient::V2::GpuBenchmarkDatasetType::GPU_BENCHMARK_DATASETS,
  }),
})
p api_instance.create_gpu_benchmark_dataset(body)
