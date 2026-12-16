# Get a skill returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.create_security_agent_skill".to_sym] = true
  config.unstable_operations["v2.get_security_agent_skill".to_sym] = true
end
api_instance = DatadogAPIClient::V2::BitsSecurityAnalystAPI.new

# there is a valid "skill" in the system
SKILL_DATA_ID = ENV["SKILL_DATA_ID"]
p api_instance.get_security_agent_skill(SKILL_DATA_ID)
