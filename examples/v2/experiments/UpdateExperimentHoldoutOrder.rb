# Update experiment holdout evaluation order returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
end
api_instance = DatadogAPIClient::V2::ExperimentsAPI.new

# there is a valid "configured_experiment" in the system
CONFIGURED_EXPERIMENT_DATA_ID = ENV["CONFIGURED_EXPERIMENT_DATA_ID"]

# there is a valid "holdout_with_experiment" in the system
HOLDOUT_WITH_EXPERIMENT_DATA_ID = ENV["HOLDOUT_WITH_EXPERIMENT_DATA_ID"]

body = DatadogAPIClient::V2::ExperimentsUpdateExperimentHoldoutOrderV2Request.new({
  data: DatadogAPIClient::V2::ExperimentsUpdateExperimentHoldoutOrderV2RequestData.new({
    attributes: DatadogAPIClient::V2::ExperimentsUpdateExperimentHoldoutOrderV2RequestDataAttributes.new({
      holdout_ids: [
        HOLDOUT_WITH_EXPERIMENT_DATA_ID,
      ],
    }),
    type: DatadogAPIClient::V2::ExperimentsExperimentHoldoutOrderV2DTODataType::EXPERIMENT_HOLDOUT_ORDERS,
  }),
})
p api_instance.update_experiment_holdout_order(CONFIGURED_EXPERIMENT_DATA_ID, body)
