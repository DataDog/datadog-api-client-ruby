# Create an API data scanner returns "Created" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.create_application_security_data_scanner".to_sym] = true
end
api_instance = DatadogAPIClient::V2::ApplicationSecurityAPI.new

body = DatadogAPIClient::V2::ApplicationSecurityDataScannerCreateRequest.new({
  data: DatadogAPIClient::V2::ApplicationSecurityDataScannerCreateData.new({
    type: DatadogAPIClient::V2::ApplicationSecurityDataScannerType::APPLICATION_SECURITY_DATA_SCANNER,
    attributes: DatadogAPIClient::V2::ApplicationSecurityDataScannerCreateAttributes.new({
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
    }),
  }),
})
p api_instance.create_application_security_data_scanner(body)
