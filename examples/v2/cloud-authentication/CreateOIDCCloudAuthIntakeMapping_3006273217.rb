# Create a Custom OIDC intake mapping with workload capabilities

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.create_oidc_cloud_auth_intake_mapping".to_sym] = true
end
api_instance = DatadogAPIClient::V2::CloudAuthenticationAPI.new

# there is a valid "oidc_cloud_auth_provider" in the system
OIDC_CLOUD_AUTH_PROVIDER_DATA_ID = ENV["OIDC_CLOUD_AUTH_PROVIDER_DATA_ID"]

body = DatadogAPIClient::V2::OIDCCloudAuthIntakeMappingCreateRequest.new({
  data: DatadogAPIClient::V2::OIDCCloudAuthIntakeMappingCreateData.new({
    type: DatadogAPIClient::V2::OIDCCloudAuthIntakeMappingType::CUSTOM_OIDC_INTAKE_MAPPING,
    attributes: DatadogAPIClient::V2::OIDCCloudAuthIntakeMappingCreateAttributes.new({
      provider_id: OIDC_CLOUD_AUTH_PROVIDER_DATA_ID,
      claim_matchers: [
        DatadogAPIClient::V2::OIDCCloudAuthClaimMatcherCreate.new({
          claim: "sub",
          mode: DatadogAPIClient::V2::OIDCCloudAuthClaimMatchMode::EXACT,
          values: [
            "system:serviceaccount:agents:example-par-agent",
          ],
        }),
      ],
      capabilities: [
        "par_enrollment",
      ],
    }),
  }),
})
p api_instance.create_oidc_cloud_auth_intake_mapping(body)
