# Update the Bits Security Analyst settings returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
end
api_instance = DatadogAPIClient::V2::BitsSecurityAnalystAPI.new

body = DatadogAPIClient::V2::SecurityAgentSettingsUpdateRequest.new({
  data: DatadogAPIClient::V2::SecurityAgentSettingsUpdateData.new({
    type: DatadogAPIClient::V2::SecurityAgentSettingsType::SETTINGS,
    attributes: DatadogAPIClient::V2::SecurityAgentSettingsUpdateAttributes.new({
      minimum_severity: DatadogAPIClient::V2::SecurityAgentMinimumSeverity::MEDIUM,
      query_filter: "source:cloudtrail",
    }),
  }),
})
p api_instance.update_security_agent_settings(body)
