# Detach a holdout from an experiment returns "The holdout was detached." response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
end
api_instance = DatadogAPIClient::V2::ExperimentsAPI.new

# there is a valid "configured_experiment" in the system
CONFIGURED_EXPERIMENT_DATA_ID = ENV["CONFIGURED_EXPERIMENT_DATA_ID"]

# there is a valid "holdout_with_experiment" in the system
HOLDOUT_WITH_EXPERIMENT_DATA_ID = ENV["HOLDOUT_WITH_EXPERIMENT_DATA_ID"]
api_instance.detach_experiment_holdout(CONFIGURED_EXPERIMENT_DATA_ID, HOLDOUT_WITH_EXPERIMENT_DATA_ID)
