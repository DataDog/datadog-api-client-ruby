# Update a holdout returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
end
api_instance = DatadogAPIClient::V2::ExperimentsAPI.new

# there is a valid "holdout" in the system
HOLDOUT_DATA_ID = ENV["HOLDOUT_DATA_ID"]

body = DatadogAPIClient::V2::ExperimentsUpdateHoldoutV2Request.new({
  data: DatadogAPIClient::V2::ExperimentsUpdateHoldoutV2RequestData.new({
    attributes: DatadogAPIClient::V2::ExperimentsUpdateHoldoutV2RequestDataAttributes.new({
      name: "holdout-14bb9543f523edde-updated",
    }),
    id: HOLDOUT_DATA_ID,
    type: DatadogAPIClient::V2::ExperimentsHoldoutV2DTODataType::HOLDOUTS,
  }),
})
p api_instance.update_holdout(HOLDOUT_DATA_ID, body)
