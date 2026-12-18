# Search Workload Protection agent events returns "OK" response with pagination

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
end
api_instance = DatadogAPIClient::V2::CSMThreatsAPI.new

body = DatadogAPIClient::V2::CSMThreatsAgentEventsSearchRequest.new({
  filter: DatadogAPIClient::V2::CSMThreatsAgentEventsQueryFilter.new({
    from: "now-15m",
    include_internal_events: false,
    query: "@evt.name:exec",
    to: "now",
  }),
  options: DatadogAPIClient::V2::CSMThreatsAgentEventsQueryOptions.new({
    time_offset: 3600,
  }),
  page: DatadogAPIClient::V2::CSMThreatsAgentEventsQueryPageOptions.new({
    cursor: "eyJzdGFydEF0IjoiQVFBQUFYS2tMS3pPbm40NGV3QUFBQUJCV0V0clRFdDZVbG8zY3pCRmNsbHJiVmxDWlEifQ==",
    limit: 25,
  }),
  sort: DatadogAPIClient::V2::CSMThreatsAgentEventsSort::TIMESTAMP_ASCENDING,
})
opts = {
  body: body,
}
api_instance.search_csm_threats_agent_events_with_pagination(opts) { |item| puts item }
