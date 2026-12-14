# Update a project with a custom default work type returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
end
api_instance = DatadogAPIClient::V2::CaseManagementAPI.new

# there is a valid "project" with a custom "case_type" in the system
PROJECT_WITH_TYPE_DATA_ID = ENV["PROJECT_WITH_TYPE_DATA_ID"]

# there is a valid "case_type" in the system
CASE_TYPE_ID = ENV["CASE_TYPE_ID"]

body = DatadogAPIClient::V2::ProjectUpdateRequest.new({
  data: DatadogAPIClient::V2::ProjectUpdate.new({
    type: DatadogAPIClient::V2::ProjectResourceType::PROJECT,
    attributes: DatadogAPIClient::V2::ProjectUpdateAttributes.new({
      default_work_type_id: CASE_TYPE_ID,
    }),
  }),
})
p api_instance.update_project(PROJECT_WITH_TYPE_DATA_ID, body)
