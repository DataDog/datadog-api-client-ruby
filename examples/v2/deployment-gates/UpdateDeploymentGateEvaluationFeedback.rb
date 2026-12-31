# Update deployment gate evaluation feedback returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.update_deployment_gate_evaluation_feedback".to_sym] = true
end
api_instance = DatadogAPIClient::V2::DeploymentGatesAPI.new

body = DatadogAPIClient::V2::UpdateDeploymentGateEvaluationFeedbackRequest.new({
  data: DatadogAPIClient::V2::UpdateDeploymentGateEvaluationFeedbackData.new({
    id: "4e1eac85-8c51-4e88-a05d-9fac2b1d4a04",
    type: DatadogAPIClient::V2::DeploymentGateFeedbackDataType::DEPLOYMENT_GATE_FEEDBACK,
    attributes: DatadogAPIClient::V2::UpdateDeploymentGateEvaluationFeedbackAttributes.new({
      verdict: DatadogAPIClient::V2::DeploymentGateFeedbackVerdict::INCORRECT,
      feedback: DatadogAPIClient::V2::DeploymentGateFeedbackLegacyValue::FALSE_POSITIVE,
      comment: "Confirmed as a real regression after checking error logs.",
    }),
  }),
})
p api_instance.update_deployment_gate_evaluation_feedback("7853af70-e6bf-49d8-a6cc-1b9b50ef0537", "4e1eac85-8c51-4e88-a05d-9fac2b1d4a04", body)
