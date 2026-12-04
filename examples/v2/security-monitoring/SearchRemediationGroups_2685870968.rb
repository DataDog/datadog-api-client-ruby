# Search remediation groups filtered by host and container vulnerabilities returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.search_remediation_groups".to_sym] = true
end
api_instance = DatadogAPIClient::V2::SecurityMonitoringAPI.new
opts = {
  filter_finding_type: [
    RemediationGroupFindingType::HOST_AND_CONTAINER_VULNERABILITY,
  ],
}
p api_instance.search_remediation_groups(opts)
