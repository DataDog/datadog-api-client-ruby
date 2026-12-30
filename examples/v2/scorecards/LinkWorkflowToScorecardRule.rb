# Link a workflow to a rule returns "No Content" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.link_workflow_to_scorecard_rule".to_sym] = true
end
api_instance = DatadogAPIClient::V2::ScorecardsAPI.new

# there is a valid "create_scorecard_rule" in the system
CREATE_SCORECARD_RULE_DATA_ID = ENV["CREATE_SCORECARD_RULE_DATA_ID"]
api_instance.link_workflow_to_scorecard_rule(CREATE_SCORECARD_RULE_DATA_ID, "9a3f1b2c-4d5e-4f60-8a7b-1c2d3e4f5a6b")
