# Clear AWS intake mapping workload capabilities

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.update_aws_cloud_auth_intake_mapping".to_sym] = true
end
api_instance = DatadogAPIClient::V2::CloudAuthenticationAPI.new

# there is a valid "aws_cloud_auth_intake_mapping_with_par" in the system
AWS_CLOUD_AUTH_INTAKE_MAPPING_WITH_PAR_DATA_ID = ENV["AWS_CLOUD_AUTH_INTAKE_MAPPING_WITH_PAR_DATA_ID"]

body = DatadogAPIClient::V2::AWSCloudAuthIntakeMappingUpdateRequest.new({
  data: DatadogAPIClient::V2::AWSCloudAuthIntakeMappingUpdateData.new({
    type: DatadogAPIClient::V2::AWSCloudAuthIntakeMappingType::AWS_CLOUD_AUTH_INTAKE_MAPPING,
    attributes: DatadogAPIClient::V2::AWSCloudAuthIntakeMappingUpdateAttributes.new({
      capabilities: [],
    }),
  }),
})
p api_instance.update_aws_cloud_auth_intake_mapping(AWS_CLOUD_AUTH_INTAKE_MAPPING_WITH_PAR_DATA_ID, body)
