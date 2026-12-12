# List procedural knowledge returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.create_security_agent_procedural_knowledge".to_sym] = true
  config.unstable_operations["v2.list_security_agent_procedural_knowledge".to_sym] = true
end
api_instance = DatadogAPIClient::V2::BitsSecurityAnalystAPI.new
opts = {
  filter_status: SecurityAgentProceduralKnowledgeStatus::DISABLED,
  page_size: 50,
}
p api_instance.list_security_agent_procedural_knowledge(opts)
