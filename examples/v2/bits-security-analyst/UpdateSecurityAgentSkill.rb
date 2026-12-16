# Update a skill returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.create_security_agent_skill".to_sym] = true
  config.unstable_operations["v2.update_security_agent_skill".to_sym] = true
end
api_instance = DatadogAPIClient::V2::BitsSecurityAnalystAPI.new

# there is a valid "skill" in the system
SKILL_DATA_ATTRIBUTES_NAME = ENV["SKILL_DATA_ATTRIBUTES_NAME"]
SKILL_DATA_ID = ENV["SKILL_DATA_ID"]

body = DatadogAPIClient::V2::SecurityAgentSkillUpdateRequest.new({
  data: DatadogAPIClient::V2::SecurityAgentSkillUpdateData.new({
    id: SKILL_DATA_ID,
    type: DatadogAPIClient::V2::SecurityAgentSkillType::SKILLS,
    attributes: DatadogAPIClient::V2::SecurityAgentSkillUpdateAttributes.new({
      name: SKILL_DATA_ATTRIBUTES_NAME,
      content: "1. Check the user's recent VPN logins.\n2. Check the device posture.\n3. Ask the user to confirm the login. Example-Bits-Security-Analyst",
      tags: [
        "source:okta",
      ],
      status: DatadogAPIClient::V2::SecurityAgentSkillStatus::DISABLED,
    }),
  }),
})
p api_instance.update_security_agent_skill(SKILL_DATA_ID, body)
