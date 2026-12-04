# Update an IaC custom rule returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.update_security_ia_c_custom_rule".to_sym] = true
end
api_instance = DatadogAPIClient::V2::CodeSecurityAPI.new

body = DatadogAPIClient::V2::SecurityIaCCustomRuleUpdateRequest.new({
  data: DatadogAPIClient::V2::SecurityIaCCustomRuleUpdateData.new({
    attributes: DatadogAPIClient::V2::SecurityIaCCustomRuleUpdateAttributes.new({
      category: DatadogAPIClient::V2::SecurityIaCCustomRuleCategory::ENCRYPTION,
      cwe_id: "CWE-311",
      description: "S3 buckets must encrypt data at rest.",
      is_published: true,
      name: "S3 bucket without encryption",
      platform: DatadogAPIClient::V2::SecurityIaCCustomRulePlatform::TERRAFORM,
      provider: "aws",
      rego_query: 'package datadog\n\nDatadogPolicy contains result if {\n\tsome i, doc in input.document\n\tsome type, resources in doc.resource\n\tsome name, resource in resources\n\ttype == "aws_s3_bucket"\n\tnot resource.server_side_encryption_configuration\n\tresult := {\n\t\t"documentId": doc.id,\n\t\t"resourceType": type,\n\t\t"resourceName": name,\n\t\t"searchKey": sprintf("resource.%s.%s", [type, name]),\n\t}\n}',
      sample_file: 'resource "aws_s3_bucket" "my_bucket" {\n  bucket = "my-bucket"\n}',
      severity: DatadogAPIClient::V2::SecurityIaCCustomRuleSeverity::HIGH,
    }),
    id: "custom-terraform-aws-s3-bucket-without-encryption",
    type: DatadogAPIClient::V2::SecurityIaCCustomRuleType::IAC_CUSTOM_RULES,
  }),
})
p api_instance.update_security_ia_c_custom_rule("rule_id", body)
