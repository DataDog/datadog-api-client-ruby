# Update holdout analysis plan returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
end
api_instance = DatadogAPIClient::V2::ExperimentsAPI.new

# there is a valid "holdout" in the system
HOLDOUT_DATA_ID = ENV["HOLDOUT_DATA_ID"]

body = DatadogAPIClient::V2::ExperimentsHoldoutAnalysisPlanV2Request.new({
  data: DatadogAPIClient::V2::ExperimentsHoldoutAnalysisPlanV2RequestData.new({
    attributes: DatadogAPIClient::V2::ExperimentsHoldoutAnalysisPlanV2Attributes.new({
      confidence_level: 0.9,
      is_cuped_enabled: true,
    }),
    id: HOLDOUT_DATA_ID,
    type: DatadogAPIClient::V2::ExperimentsAnalysisPlanWriteV2RequestDataType::ANALYSIS_PLANS,
  }),
})
p api_instance.update_holdout_analysis_plan(HOLDOUT_DATA_ID, body)
