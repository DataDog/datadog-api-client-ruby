# List holdout experiments returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
end
api_instance = DatadogAPIClient::V2::ExperimentsAPI.new

# there is a valid "holdout" in the system
HOLDOUT_DATA_ID = ENV["HOLDOUT_DATA_ID"]
p api_instance.list_holdout_experiments(HOLDOUT_DATA_ID)
