# Update guidance returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.update_security_agent_guidance".to_sym] = true
end
api_instance = DatadogAPIClient::V2::BitsSecurityAnalystAPI.new

body = DatadogAPIClient::V2::SecurityAgentGuidanceUpdateRequest.new({
  data: DatadogAPIClient::V2::SecurityAgentGuidanceUpdateData.new({
    attributes: DatadogAPIClient::V2::SecurityAgentGuidanceUpdateAttributes.new({
      content: "1. Check approved travel tickets. 2. Verify MFA method and device posture.",
      expected_version: 1,
      name: "Okta impossible travel triage",
      status: DatadogAPIClient::V2::SecurityAgentGuidanceStatus::ENABLED,
      tags: [
        "source:okta",
      ],
    }),
    type: DatadogAPIClient::V2::SecurityAgentGuidanceType::GUIDANCE,
  }),
})
p api_instance.update_security_agent_guidance("guidance_id", body)
