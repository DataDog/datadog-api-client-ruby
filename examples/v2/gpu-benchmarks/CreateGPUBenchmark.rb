# Create a GPU benchmark returns "Created" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.create_gpu_benchmark".to_sym] = true
end
api_instance = DatadogAPIClient::V2::GPUBenchmarksAPI.new

body = DatadogAPIClient::V2::GpuBenchmarkCreateRequest.new({
  data: DatadogAPIClient::V2::GpuBenchmarkCreateData.new({
    attributes: DatadogAPIClient::V2::GpuBenchmarkCreateAttributes.new({
      deployment: DatadogAPIClient::V2::GpuBenchmarkDeployment.new({
        datacenter: "us-east-1",
        env: "prod",
        name: "llama-70b-vllm",
        namespace: "inference",
        source: DatadogAPIClient::V2::GpuBenchmarkDeploymentSource::VLLM,
        tag_key: DatadogAPIClient::V2::GpuBenchmarkDeploymentTagKey::SERVICE,
      }),
      endpoint: DatadogAPIClient::V2::GpuBenchmarkEndpointInput.new({
        extra_body: DatadogAPIClient::V2::GpuBenchmarkExtraBody.new({}),
        headers: [
          DatadogAPIClient::V2::GpuBenchmarkHeaderInput.new({
            name: "Authorization",
            value: "Bearer <token>",
          }),
        ],
        model: "meta-llama/Llama-3.1-8B-Instruct",
        server_metrics_urls: [
          "http://llama-70b-vllm-worker.inference.svc:8000/metrics",
        ],
        streaming: true,
        url: "https://inference.example.com/v1",
      }),
      gpu: DatadogAPIClient::V2::GpuBenchmarkGpu.new({
        count: 8,
        hour_price_usd: 5.5,
        type: "B200",
      }),
      location: DatadogAPIClient::V2::GpuBenchmarkLocation.new({
        orch_cluster_id: "9f2b3c1e-6a2d-4c7e-9a1f-2b3c4d5e6f70",
        type: DatadogAPIClient::V2::GpuBenchmarkLocationType::DATADOG,
      }),
      max_duration_seconds: 600,
      name: "Llama 70B on H100",
      schedule: DatadogAPIClient::V2::GpuBenchmarkScheduleInput.new({
        cron: "0 6 * * *",
        paused: false,
      }),
      tags: [
        "team:inference",
        "cost_center:ml-platform",
      ],
      targets: DatadogAPIClient::V2::GpuBenchmarkTargets.new({
        itl_ms: 50,
        ttft_ms: 500,
      }),
      workload: DatadogAPIClient::V2::GpuBenchmarkWorkload.new({
        concurrency: 8,
        dataset: DatadogAPIClient::V2::GpuBenchmarkWorkloadDataset.new({
          dataset_id: "3f8b2c1e-6d4a-4e9b-8c7f-1a2b3c4d5e6f",
          replay: DatadogAPIClient::V2::GpuBenchmarkDatasetReplay::CONCURRENCY,
        }),
        dataset_entries: 1000,
        force_min_tokens: false,
        input_tokens: DatadogAPIClient::V2::GpuBenchmarkDistribution.new({
          mean: 1024,
          stddev: 0,
        }),
        output_tokens: DatadogAPIClient::V2::GpuBenchmarkDistribution.new({
          mean: 1024,
          stddev: 0,
        }),
        random_seed: 42,
        request_count: 1000,
        scenario: DatadogAPIClient::V2::GpuBenchmarkScenario.new({
          context: DatadogAPIClient::V2::GpuBenchmarkScenarioContext::CONTEXT_1M,
          duration_seconds: 1800,
          name: DatadogAPIClient::V2::GpuBenchmarkScenarioName::AGENTX,
        }),
        turns: DatadogAPIClient::V2::GpuBenchmarkDistribution.new({
          mean: 1024,
          stddev: 0,
        }),
        warmup_concurrency: 4,
        warmup_request_count: 10,
      }),
    }),
    type: DatadogAPIClient::V2::GpuBenchmarkType::GPU_BENCHMARKS,
  }),
})
p api_instance.create_gpu_benchmark(body)
