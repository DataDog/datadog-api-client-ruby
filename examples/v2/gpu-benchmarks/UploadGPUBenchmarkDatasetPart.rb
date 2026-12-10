# Upload a GPU benchmark dataset part returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.upload_gpu_benchmark_dataset_part".to_sym] = true
end
api_instance = DatadogAPIClient::V2::GPUBenchmarksAPI.new
p api_instance.upload_gpu_benchmark_dataset_part("9b1deb4d-3b7d-4bad-9bdd-2b0d7b3dcb6d", 9223372036854775807, File.open("gpu-benchmark-dataset-part.jsonl", "r"))
