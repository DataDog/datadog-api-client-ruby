# Create a saved filter returns "Created" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
end
api_instance = DatadogAPIClient::V2::FeatureFlagsAPI.new

body = DatadogAPIClient::V2::CreateSavedFilterRequest.new({
  data: DatadogAPIClient::V2::CreateSavedFilterData.new({
    type: DatadogAPIClient::V2::SavedFilterDataType::SAVED_FILTERS,
    attributes: DatadogAPIClient::V2::CreateSavedFilterAttributes.new({
      name: "Early access users",
      description: "Users selected by email address or organization ID.",
      creation_type: DatadogAPIClient::V2::SavedFilterCreationType::RULES,
      targeting_rules: [
        DatadogAPIClient::V2::SavedFilterTargetingRuleRequest.new({
          conditions: [
            DatadogAPIClient::V2::SavedFilterConditionRequest.new({
              operator: DatadogAPIClient::V2::SavedFilterConditionOperator::ONE_OF,
              attribute: "user_id",
              value: [
                "test-user-1",
                "test-user-2",
              ],
            }),
          ],
        }),
      ],
      migration_metadata: {
        "provider": "launchdarkly", "segment_key": "early-access-users",
      },
    }),
  }),
})
p api_instance.create_saved_filter(body)
