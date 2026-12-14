# Update an AWS cloud authentication intake mapping returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.update_aws_cloud_auth_intake_mapping".to_sym] = true
end
api_instance = DatadogAPIClient::V2::CloudAuthenticationAPI.new

body = DatadogAPIClient::V2::AWSCloudAuthIntakeMappingUpdateRequest.new({
  data: DatadogAPIClient::V2::AWSCloudAuthIntakeMappingUpdateData.new({
    id: "c5c758c6-18c2-4484-ae3f-46b84128404a",
    type: DatadogAPIClient::V2::AWSCloudAuthIntakeMappingType::AWS_CLOUD_AUTH_INTAKE_MAPPING,
    attributes: DatadogAPIClient::V2::AWSCloudAuthIntakeMappingUpdateAttributes.new({
      arn_pattern: "arn:aws:sts::123456789012:assumed-role/DatadogAgentRole/*",
      capabilities: [
        "par_enrollment",
        "remote_config",
      ],
    }),
  }),
})
p api_instance.update_aws_cloud_auth_intake_mapping("intake_mapping_id", body)
