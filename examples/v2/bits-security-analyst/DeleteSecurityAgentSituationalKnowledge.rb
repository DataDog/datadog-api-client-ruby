# Delete a situational knowledge entry returns "No Content" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.create_security_agent_situational_knowledge".to_sym] = true
  config.unstable_operations["v2.delete_security_agent_situational_knowledge".to_sym] = true
end
api_instance = DatadogAPIClient::V2::BitsSecurityAnalystAPI.new

# there is a valid "situational_knowledge" in the system
SITUATIONAL_KNOWLEDGE_DATA_ID = ENV["SITUATIONAL_KNOWLEDGE_DATA_ID"]
api_instance.delete_security_agent_situational_knowledge(SITUATIONAL_KNOWLEDGE_DATA_ID)
