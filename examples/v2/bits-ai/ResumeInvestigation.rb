# Resume a Bits AI investigation returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.resume_investigation".to_sym] = true
end
api_instance = DatadogAPIClient::V2::BitsAIAPI.new

body = DatadogAPIClient::V2::ResumeInvestigationRequest.new({
  data: DatadogAPIClient::V2::ResumeInvestigationRequestData.new({
    attributes: DatadogAPIClient::V2::ResumeInvestigationRequestDataAttributes.new({
      message: "Check the deployment timeline.",
    }),
    type: DatadogAPIClient::V2::ResumeInvestigationRequestType::RESUME_INVESTIGATION_REQUEST,
  }),
})
p api_instance.resume_investigation("id", body)
