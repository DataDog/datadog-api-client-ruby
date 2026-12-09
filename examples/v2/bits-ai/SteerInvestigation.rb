# Steer a Bits AI investigation returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.steer_investigation".to_sym] = true
end
api_instance = DatadogAPIClient::V2::BitsAIAPI.new

body = DatadogAPIClient::V2::SteerInvestigationRequest.new({
  data: DatadogAPIClient::V2::SteerInvestigationRequestData.new({
    attributes: DatadogAPIClient::V2::SteerInvestigationRequestDataAttributes.new({
      message: "Focus on the checkout service.",
    }),
    type: DatadogAPIClient::V2::SteerInvestigationRequestType::STEER_INVESTIGATION_REQUEST,
  }),
})
p api_instance.steer_investigation("id", body)
