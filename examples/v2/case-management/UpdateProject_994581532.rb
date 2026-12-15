# Update a project with pinned Jira integration template returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
end
api_instance = DatadogAPIClient::V2::CaseManagementAPI.new

body = DatadogAPIClient::V2::ProjectUpdateRequest.new({
  data: DatadogAPIClient::V2::ProjectUpdate.new({
    type: DatadogAPIClient::V2::ProjectResourceType::PROJECT,
    attributes: DatadogAPIClient::V2::ProjectUpdateAttributes.new({
      settings: DatadogAPIClient::V2::ProjectSettings.new({
        integration_jira: DatadogAPIClient::V2::IntegrationJira.new({
          template_id: "8c6a4d6e-3f2b-4c1a-9e7d-2b5f0a1c9d84",
          inbound_creation: DatadogAPIClient::V2::IntegrationJiraInboundCreation.new({
            enabled: true,
            work_type_id: "00000000-0000-0000-0000-000000000001",
          }),
        }),
      }),
    }),
  }),
})
p api_instance.update_project("project_id", body)
