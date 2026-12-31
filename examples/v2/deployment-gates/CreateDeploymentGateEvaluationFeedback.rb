# Create deployment gate evaluation feedback returns "Created" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.create_deployment_gate_evaluation_feedback".to_sym] = true
end
api_instance = DatadogAPIClient::V2::DeploymentGatesAPI.new

body = DatadogAPIClient::V2::CreateDeploymentGateEvaluationFeedbackRequest.new({
  data: DatadogAPIClient::V2::CreateDeploymentGateEvaluationFeedbackData.new({
    id: "9f3c7e12-4a8b-4d6e-91c2-3b5a7d9e0f12",
    type: DatadogAPIClient::V2::DeploymentGateEvaluationFeedbackRequestDataType::GATE_EVALUATION_FEEDBACK,
    attributes: DatadogAPIClient::V2::CreateDeploymentGateEvaluationFeedbackWithVerdictAttributes.new({
      verdict: DatadogAPIClient::V2::DeploymentGateFeedbackVerdict::INCORRECT,
      rule_evaluation_id: "2c9c8b63-6a3f-4c66-8e3b-7d8a0f9b2e02",
      comment: "Monitor fired due to a planned load test rather than a deployment regression.",
      notification_kind: DatadogAPIClient::V2::DeploymentGateFeedbackNotificationKind::BLOCKING,
    }),
  }),
})
p api_instance.create_deployment_gate_evaluation_feedback("7853af70-e6bf-49d8-a6cc-1b9b50ef0537", body)
