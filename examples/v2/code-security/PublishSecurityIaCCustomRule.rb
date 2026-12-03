# Publish or unpublish an IaC custom rule returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.publish_security_ia_c_custom_rule".to_sym] = true
end
api_instance = DatadogAPIClient::V2::CodeSecurityAPI.new

body = DatadogAPIClient::V2::SecurityIaCCustomRulePublishRequest.new({
  data: DatadogAPIClient::V2::SecurityIaCCustomRulePublishData.new({
    attributes: DatadogAPIClient::V2::SecurityIaCCustomRulePublishAttributes.new({
      is_published: true,
    }),
    id: "custom-terraform-aws-s3-bucket-without-encryption",
    type: DatadogAPIClient::V2::SecurityIaCCustomRuleType::IAC_CUSTOM_RULES,
  }),
})
p api_instance.publish_security_ia_c_custom_rule("rule_id", body)
