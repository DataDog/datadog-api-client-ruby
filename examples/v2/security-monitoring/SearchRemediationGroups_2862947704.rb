# Search remediation groups filtered by status and assignee returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.search_remediation_groups".to_sym] = true
end
api_instance = DatadogAPIClient::V2::SecurityMonitoringAPI.new
opts = {
  filter_status: [
    RemediationGroupStatus::TRIAGE,
    RemediationGroupStatus::OPEN,
  ],
  filter_assignee_id: [
    "unassigned",
  ],
}
p api_instance.search_remediation_groups(opts)
