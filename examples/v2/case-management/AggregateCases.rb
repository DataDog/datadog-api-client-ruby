# Aggregate cases returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
end
api_instance = DatadogAPIClient::V2::CaseManagementAPI.new

body = DatadogAPIClient::V2::CaseAggregateRequest.new({
  data: DatadogAPIClient::V2::CaseAggregateRequestData.new({
    attributes: DatadogAPIClient::V2::CaseAggregateRequestAttributes.new({
      group_by: DatadogAPIClient::V2::CaseAggregateGroupBy.new({
        groups: [
          "status",
        ],
        limit: 14,
      }),
      query_filter: "status:OPEN",
    }),
    type: DatadogAPIClient::V2::CaseAggregateResourceType::AGGREGATE,
  }),
})
opts = {
  from: 1636625471000,
  to: 1636629071000,
}
p api_instance.aggregate_cases(body, opts)
