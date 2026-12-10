# Get the health of a batch of rules returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
end
api_instance = DatadogAPIClient::V2::SecurityMonitoringAPI.new

# there is a valid "rule_health" in the system
RULE_HEALTH_ATTRIBUTES_RULEID = ENV["RULE_HEALTH_ATTRIBUTES_RULEID"]

body = DatadogAPIClient::V2::SecurityMonitoringRuleHealthBatchGetRequest.new({
  data: DatadogAPIClient::V2::SecurityMonitoringRuleHealthBatchGetRequestData.new({
    attributes: DatadogAPIClient::V2::SecurityMonitoringRuleHealthBatchGetRequestAttributes.new({
      rule_ids: [
        RULE_HEALTH_ATTRIBUTES_RULEID,
      ],
    }),
    type: DatadogAPIClient::V2::SecurityMonitoringRuleHealthBatchGetRequestType::BATCH_GET_RULE_HEALTH_REQUEST,
  }),
})
p api_instance.batch_get_security_monitoring_rule_health(body)
