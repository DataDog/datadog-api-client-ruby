# Update a Model Lab run returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.update_model_lab_run".to_sym] = true
end
api_instance = DatadogAPIClient::V2::ModelLabAPIAPI.new

body = DatadogAPIClient::V2::ModelLabRunUpdateRequest.new({
  data: DatadogAPIClient::V2::ModelLabRunUpdateDataRequest.new({
    id: "42",
    type: DatadogAPIClient::V2::ModelLabRunType::RUNS,
    attributes: DatadogAPIClient::V2::ModelLabRunUpdateDataAttributesRequest.new({
      name: "llama-8b sweep 3",
    }),
  }),
})
p api_instance.update_model_lab_run(42, body)
