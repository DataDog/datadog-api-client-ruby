# List skills returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
end
api_instance = DatadogAPIClient::V2::BitsSecurityAnalystAPI.new
opts = {
  filter_status: SecurityAgentSkillStatus::DISABLED,
  page_size: 50,
}
p api_instance.list_security_agent_skills(opts)
