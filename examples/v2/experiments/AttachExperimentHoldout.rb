# Attach a holdout to an experiment returns "The holdout was attached." response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
end
api_instance = DatadogAPIClient::V2::ExperimentsAPI.new

# there is a valid "configured_experiment" in the system
CONFIGURED_EXPERIMENT_DATA_ID = ENV["CONFIGURED_EXPERIMENT_DATA_ID"]

# there is a valid "holdout" in the system
HOLDOUT_DATA_ID = ENV["HOLDOUT_DATA_ID"]

body = DatadogAPIClient::V2::ExperimentsAttachExperimentHoldoutV2Request.new({
  data: DatadogAPIClient::V2::ExperimentsAttachExperimentHoldoutV2RequestData.new({
    id: HOLDOUT_DATA_ID,
    type: DatadogAPIClient::V2::ExperimentsExperimentHoldoutV2DTODataType::EXPERIMENT_HOLDOUTS,
  }),
})
api_instance.attach_experiment_holdout(CONFIGURED_EXPERIMENT_DATA_ID, body)
