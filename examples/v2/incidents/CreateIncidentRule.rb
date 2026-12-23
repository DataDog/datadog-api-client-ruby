# Create an incident rule returns "Created" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.create_incident_rule".to_sym] = true
end
api_instance = DatadogAPIClient::V2::IncidentsAPI.new

body = DatadogAPIClient::V2::IncidentRuleRequest.new({
  data: DatadogAPIClient::V2::IncidentRuleDataRequest.new({
    type: DatadogAPIClient::V2::IncidentRuleType::INCIDENT_RULES,
    attributes: DatadogAPIClient::V2::IncidentRuleDataAttributesRequest.new({
      execution_type: DatadogAPIClient::V2::IncidentRuleExecutionType::SINGLE_EXECUTION,
      condition_table_type: 1,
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
      match_any_condition: false,
      task_id: DatadogAPIClient::V2::IncidentRuleTaskIDType::NOTIFY_INCIDENT_HANDLES_JOB,
      task_payload: "{}",
      enabled: true,
      incident_type_uuid: "00000000-0000-0000-0000-000000000000",
      trigger: DatadogAPIClient::V2::IncidentRuleTriggerType::INCIDENT_CREATED_TRIGGER,
    }),
  }),
})
p api_instance.create_incident_rule(body)
