# Delete a rule returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
end
api_instance = DatadogAPIClient::V2::ScorecardsAPI.new

# there is a valid "rule_in_new_scorecard" in the system
RULE_IN_NEW_SCORECARD_DATA_ID = ENV["RULE_IN_NEW_SCORECARD_DATA_ID"]
api_instance.delete_scorecard_rule(RULE_IN_NEW_SCORECARD_DATA_ID)
