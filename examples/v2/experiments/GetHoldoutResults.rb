# Get holdout results returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
end
api_instance = DatadogAPIClient::V2::ExperimentsAPI.new
p api_instance.get_holdout_results("f1f2f3f4-0000-0000-0000-000000000000", ExperimentsHoldoutResultsPhase::PRIMARY)
