# Create guidance returns "Created" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.create_security_agent_guidance".to_sym] = true
end
api_instance = DatadogAPIClient::V2::BitsSecurityAnalystAPI.new

body = DatadogAPIClient::V2::SecurityAgentGuidanceCreateRequest.new({
  data: DatadogAPIClient::V2::SecurityAgentGuidanceCreateData.new({
    attributes: DatadogAPIClient::V2::SecurityAgentGuidanceCreateAttributes.new({
      content: "1. Check whether the user has an approved travel ticket. 2. Verify MFA method and device posture.",
      name: "Okta impossible travel triage",
      status: DatadogAPIClient::V2::SecurityAgentGuidanceStatus::ENABLED,
      tags: [
        "source:okta",
      ],
    }),
    type: DatadogAPIClient::V2::SecurityAgentGuidanceType::GUIDANCE,
  }),
})
p api_instance.create_security_agent_guidance(body)
