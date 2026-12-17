# Update an API data scanner returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.update_application_security_data_scanner".to_sym] = true
end
api_instance = DatadogAPIClient::V2::ApplicationSecurityAPI.new

body = DatadogAPIClient::V2::ApplicationSecurityDataScannerUpdateRequest.new({
  data: DatadogAPIClient::V2::ApplicationSecurityDataScannerUpdateData.new({
    id: "2f2d5b2e-3f6a-4c8e-9a51-0b7d4c1e8f20",
    type: DatadogAPIClient::V2::ApplicationSecurityDataScannerType::APPLICATION_SECURITY_DATA_SCANNER,
    attributes: DatadogAPIClient::V2::ApplicationSecurityDataScannerUpdateAttributes.new({
      name: "My token scanner",
      description: "Finds API tokens in request and response parameters.",
      key: DatadogAPIClient::V2::ApplicationSecurityDataScannerCondition.new({
        operator: DatadogAPIClient::V2::ApplicationSecurityDataScannerConditionOperator::MATCH_REGEX,
        parameters: DatadogAPIClient::V2::ApplicationSecurityDataScannerConditionParameters.new({
          regex: "(?i)token",
          list: [
            "api_token",
          ],
          options: DatadogAPIClient::V2::ApplicationSecurityDataScannerConditionOptions.new({
            case_sensitive: false,
            min_length: 8,
          }),
        }),
      }),
      value: DatadogAPIClient::V2::ApplicationSecurityDataScannerCondition.new({
        operator: DatadogAPIClient::V2::ApplicationSecurityDataScannerConditionOperator::MATCH_REGEX,
        parameters: DatadogAPIClient::V2::ApplicationSecurityDataScannerConditionParameters.new({
          regex: "(?i)token",
          list: [
            "api_token",
          ],
          options: DatadogAPIClient::V2::ApplicationSecurityDataScannerConditionOptions.new({
            case_sensitive: false,
            min_length: 8,
          }),
        }),
      }),
      tags: DatadogAPIClient::V2::ApplicationSecurityDataScannerTags.new({
        category: "credentials",
        type: "token",
      }),
      is_enabled: false,
    }),
  }),
})
p api_instance.update_application_security_data_scanner("scanner_id", body)
