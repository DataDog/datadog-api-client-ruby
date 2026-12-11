# Create a recovery request returns "Accepted" response

require "datadog_api_client"
api_instance = DatadogAPIClient::V2::RUMRecoveryAPI.new

body = DatadogAPIClient::V2::RUMRecoveryCreateRequest.new({
  data: DatadogAPIClient::V2::RUMRecoveryCreateData.new({
    attributes: DatadogAPIClient::V2::RUMRecoverySessionsCreateAttributes.new({
      request_type: DatadogAPIClient::V2::RUMRecoverySessionsRequestType::SESSIONS,
      sessions: [
        DatadogAPIClient::V2::RUMRecoverySessionInput.new({
          application_id: "abcd1234-0000-0000-abcd-1234abcd5678",
          session_id: "00000000-0000-4000-8000-000000000001",
        }),
      ],
    }),
    type: "rum_recovery_request",
  }),
})
p api_instance.create_rum_recovery_request(body)
