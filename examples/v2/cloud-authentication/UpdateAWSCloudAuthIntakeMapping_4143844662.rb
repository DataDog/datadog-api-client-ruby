# Update AWS intake mapping ARN pattern

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.update_aws_cloud_auth_intake_mapping".to_sym] = true
end
api_instance = DatadogAPIClient::V2::CloudAuthenticationAPI.new

# there is a valid "aws_cloud_auth_intake_mapping_with_par" in the system
AWS_CLOUD_AUTH_INTAKE_MAPPING_WITH_PAR_DATA_ID = ENV["AWS_CLOUD_AUTH_INTAKE_MAPPING_WITH_PAR_DATA_ID"]

# there is an integrated AWS test account for WIF
AWS_WIF_ACCOUNT_V2_DATA_0_ATTRIBUTES_AWS_ACCOUNT_ID = ENV["AWS_WIF_ACCOUNT_V2_DATA_0_ATTRIBUTES_AWS_ACCOUNT_ID"]

body = DatadogAPIClient::V2::AWSCloudAuthIntakeMappingUpdateRequest.new({
  data: DatadogAPIClient::V2::AWSCloudAuthIntakeMappingUpdateData.new({
    type: DatadogAPIClient::V2::AWSCloudAuthIntakeMappingType::AWS_CLOUD_AUTH_INTAKE_MAPPING,
    attributes: DatadogAPIClient::V2::AWSCloudAuthIntakeMappingUpdateAttributes.new({
      arn_pattern: "arn:aws:sts::123456789012:assumed-role/DatadogAgent-updated-de20b7e944abfac3/*",
    }),
  }),
})
p api_instance.update_aws_cloud_auth_intake_mapping(AWS_CLOUD_AUTH_INTAKE_MAPPING_WITH_PAR_DATA_ID, body)
