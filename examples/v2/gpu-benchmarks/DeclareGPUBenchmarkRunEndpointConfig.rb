# Declare a run's endpoint configuration returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.declare_gpu_benchmark_run_endpoint_config".to_sym] = true
end
api_instance = DatadogAPIClient::V2::GPUBenchmarksAPI.new

body = DatadogAPIClient::V2::GpuBenchmarkEndpointConfigRequest.new({
  data: DatadogAPIClient::V2::GpuBenchmarkEndpointConfigData.new({
    attributes: DatadogAPIClient::V2::GpuBenchmarkEndpointConfigAttributes.new({
      captured_at: "2026-11-23T15:00:00Z",
      engine: DatadogAPIClient::V2::GpuBenchmarkInferenceEngine::VLLM,
      engine_version: "a6a8c560",
      groups: [
        DatadogAPIClient::V2::GpuBenchmarkEndpointConfigGroup.new({
          block_size: 16,
          data_parallel: 1,
          expert_parallel: 1,
          gpu_memory_utilization: 0.9,
          gpu_model: "NVIDIA H100 80GB HBM3",
          gpus_per_replica: 8,
          image: "vllm/vllm-openai:v0.6.3",
          instance_type: "p5.48xlarge",
          kv_cache_dtype: "fp8",
          kv_cache_size_tokens: 1048576,
          kv_offloading: "lmcache",
          max_batched_tokens: 8192,
          max_model_len: 131072,
          max_num_seqs: 256,
          pipeline_parallel: 1,
          prefix_caching: true,
          quantization: "fp8",
          replicas: 2,
          role: DatadogAPIClient::V2::GpuBenchmarkConfigGroupRole::AGGREGATED,
          settings: [
            DatadogAPIClient::V2::GpuBenchmarkEndpointConfigSetting.new({
              name: "engine.hicache_size",
              value: "120",
            }),
          ],
          speculative_decoding: "eagle",
          tensor_parallel: 8,
        }),
      ],
      model: "datadog/scout-1.0",
      source: DatadogAPIClient::V2::GpuBenchmarkEndpointConfigSource::BASETEN_API,
    }),
    id: "0c1d2e3f-4a5b-4c6d-8e7f-a0b1c2d3e4f5",
    type: DatadogAPIClient::V2::GpuBenchmarkEndpointConfigType::GPU_BENCHMARK_ENDPOINT_CONFIGS,
  }),
})
p api_instance.declare_gpu_benchmark_run_endpoint_config("9b1deb4d-3b7d-4bad-9bdd-2b0d7b3dcb6d", body)
