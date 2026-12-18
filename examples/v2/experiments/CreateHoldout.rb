# Create a holdout returns "Created" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
end
api_instance = DatadogAPIClient::V2::ExperimentsAPI.new

# there is a valid "experiment_metric" in the system
EXPERIMENT_METRIC_DATA_ID = ENV["EXPERIMENT_METRIC_DATA_ID"]

# there is a valid "experiment_subject_type" in the system
EXPERIMENT_SUBJECT_TYPE_DATA_ID = ENV["EXPERIMENT_SUBJECT_TYPE_DATA_ID"]

body = DatadogAPIClient::V2::ExperimentsCreateHoldoutV2Request.new({
  data: DatadogAPIClient::V2::ExperimentsCreateHoldoutV2RequestData.new({
    attributes: DatadogAPIClient::V2::ExperimentsCreateManagedHoldoutV2RequestAttributes.new({
      analysis_end: (Time.now + 14 * 86400),
      analysis_start: (Time.now + 7 * 86400),
      decision_metrics: [
        DatadogAPIClient::V2::ExperimentsCreateExperimentV2RequestDataAttributesDecisionMetricsItems.new({
          is_primary: true,
          metric_id: EXPERIMENT_METRIC_DATA_ID,
        }),
      ],
      experiment_inclusion_end: (Time.now + 7 * 86400),
      experiment_inclusion_start: (Time.now + 1 * 86400),
      holdout_type: DatadogAPIClient::V2::ExperimentsHoldoutFilterType::SELECTIVE,
      uses_datadog_feature_flags: true,
      name: "holdout-14bb9543f523edde",
      subject_type_id: EXPERIMENT_SUBJECT_TYPE_DATA_ID,
      traffic_allocation: 0.05,
    }),
    type: DatadogAPIClient::V2::ExperimentsHoldoutV2DTODataType::HOLDOUTS,
  }),
})
p api_instance.create_holdout(body)
