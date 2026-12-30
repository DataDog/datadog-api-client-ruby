# Unlink the workflow from a rule returns "No Content" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.unlink_workflow_from_scorecard_rule".to_sym] = true
end
api_instance = DatadogAPIClient::V2::ScorecardsAPI.new

# there is a valid "create_scorecard_rule" in the system
CREATE_SCORECARD_RULE_DATA_ID = ENV["CREATE_SCORECARD_RULE_DATA_ID"]
api_instance.unlink_workflow_from_scorecard_rule(CREATE_SCORECARD_RULE_DATA_ID)
