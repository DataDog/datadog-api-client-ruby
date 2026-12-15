# Create Jira issue for case returns "Accepted" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
end
api_instance = DatadogAPIClient::V2::CaseManagementAPI.new

body = DatadogAPIClient::V2::JiraIssueCreateRequest.new({
  data: DatadogAPIClient::V2::JiraIssueCreateData.new({
    type: DatadogAPIClient::V2::JiraIssueResourceType::ISSUES,
    attributes: DatadogAPIClient::V2::JiraIssueCreateAttributes.new({
      jira_account_id: "1234",
      project_id: "5678",
      issue_type_id: "10001",
      fields: {},
    }),
  }),
})
p api_instance.create_case_jira_issue("case_id", body)
