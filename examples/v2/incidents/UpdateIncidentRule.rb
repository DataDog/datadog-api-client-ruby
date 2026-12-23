# Update an incident rule returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.update_incident_rule".to_sym] = true
end
api_instance = DatadogAPIClient::V2::IncidentsAPI.new

body = DatadogAPIClient::V2::IncidentRulePatchRequest.new({
  data: DatadogAPIClient::V2::IncidentRulePatchDataRequest.new({
    id: "00000000-0000-0000-0000-000000000000",
    type: DatadogAPIClient::V2::IncidentRuleType::INCIDENT_RULES,
    attributes: DatadogAPIClient::V2::IncidentRulePatchDataAttributesRequest.new({
      condition: DatadogAPIClient::V2::IncidentRuleQueryCondition.new({
        raw_query: "severity:SEV-1",
        normalized_query: "severity:SEV-1",
      }),
      conditions: [
        DatadogAPIClient::V2::IncidentRuleCondition.new({
          field: "severity",
          values: [
            "SEV-1",
            "SEV-2",
          ],
        }),
      ],
      task_payload: "{}",
      enabled: true,
      trigger: DatadogAPIClient::V2::IncidentRuleTriggerType::INCIDENT_CREATED_TRIGGER,
    }),
  }),
})
p api_instance.update_incident_rule("9b1deb4d-3b7d-4bad-9bdd-2b0d7b3dcb6d", body)
