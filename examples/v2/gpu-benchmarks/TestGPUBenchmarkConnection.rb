# Test the connection to an endpoint returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.test_gpu_benchmark_connection".to_sym] = true
end
api_instance = DatadogAPIClient::V2::GPUBenchmarksAPI.new

body = DatadogAPIClient::V2::GpuBenchmarkConnectionTestRequest.new({
  data: DatadogAPIClient::V2::GpuBenchmarkConnectionTestCreateData.new({
    attributes: DatadogAPIClient::V2::GpuBenchmarkConnectionTestCreateAttributes.new({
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
    }),
    type: DatadogAPIClient::V2::GpuBenchmarkConnectionTestType::GPU_BENCHMARK_CONNECTION_TESTS,
  }),
})
p api_instance.test_gpu_benchmark_connection(body)
