# Create a project returns "CREATED" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
end
api_instance = DatadogAPIClient::V2::CaseManagementAPI.new

body = DatadogAPIClient::V2::ProjectCreateRequest.new({
  data: DatadogAPIClient::V2::ProjectCreate.new({
    type: DatadogAPIClient::V2::ProjectResourceType::PROJECT,
    attributes: DatadogAPIClient::V2::ProjectCreateAttributes.new({
      name: "Security Investigation",
      key: "SEC",
      enabled_custom_case_types: [],
      default_work_type_id: "00000000-0000-0000-0000-000000000001",
    }),
  }),
})
p api_instance.create_project(body)
