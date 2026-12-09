# Create a saved filter accepts an empty creation type

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
end
api_instance = DatadogAPIClient::V2::FeatureFlagsAPI.new

body = DatadogAPIClient::V2::CreateSavedFilterRequest.new({
  data: DatadogAPIClient::V2::CreateSavedFilterData.new({
    type: DatadogAPIClient::V2::SavedFilterDataType::SAVED_FILTERS,
    attributes: DatadogAPIClient::V2::CreateSavedFilterAttributes.new({
      name: "Test create saved filter Example-Feature-Flag",
      targeting_rules: [
        DatadogAPIClient::V2::SavedFilterTargetingRuleRequest.new({
          conditions: [
            DatadogAPIClient::V2::SavedFilterConditionRequest.new({
              operator: DatadogAPIClient::V2::SavedFilterConditionOperator::ONE_OF,
              attribute: "test_saved_filter_example-feature-flag",
              value: [
                "test-user-1",
                "test-user-2",
              ],
            }),
          ],
        }),
      ],
      creation_type: DatadogAPIClient::V2::CreateSavedFilterCreationType::DEFAULT,
    }),
  }),
})
p api_instance.create_saved_filter(body)
