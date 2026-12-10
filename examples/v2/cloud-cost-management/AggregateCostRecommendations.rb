# Aggregate cost recommendations returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.aggregate_cost_recommendations".to_sym] = true
end
api_instance = DatadogAPIClient::V2::CloudCostManagementAPI.new

body = DatadogAPIClient::V2::RecommendationsAggregateRequest.new({
  data: DatadogAPIClient::V2::RecommendationsAggregateRequestData.new({
    attributes: DatadogAPIClient::V2::RecommendationsAggregateRequestAttributes.new({
      computes: [
        DatadogAPIClient::V2::RecommendationsAggregateCompute.new({
          aggregation: DatadogAPIClient::V2::RecommendationsAggregateFunction::SUM,
          expression: "@potential_daily_savings",
          output: "savings",
        }),
        DatadogAPIClient::V2::RecommendationsAggregateCompute.new({
          aggregation: DatadogAPIClient::V2::RecommendationsAggregateFunction::COUNT,
          output: "recs",
        }),
      ],
      filter: "@status:Open",
      group_by: [
        DatadogAPIClient::V2::RecommendationsAggregateGroupBy.new({
          expression: "@cloud_provider",
          limit: 5,
          sort: DatadogAPIClient::V2::RecommendationsAggregateSort.new({
            aggregation: DatadogAPIClient::V2::RecommendationsAggregateFunction::SUM,
            expression: "@potential_daily_savings",
            order: DatadogAPIClient::V2::QuerySortOrder::DESC,
            type: DatadogAPIClient::V2::RecommendationsAggregateSortType::MEASURE,
          }),
        }),
        DatadogAPIClient::V2::RecommendationsAggregateGroupBy.new({
          expression: "@resource_type",
          limit: 20,
          sort: DatadogAPIClient::V2::RecommendationsAggregateSort.new({
            aggregation: DatadogAPIClient::V2::RecommendationsAggregateFunction::SUM,
            expression: "@potential_daily_savings",
            order: DatadogAPIClient::V2::QuerySortOrder::DESC,
            type: DatadogAPIClient::V2::RecommendationsAggregateSortType::MEASURE,
          }),
        }),
      ],
    }),
    type: DatadogAPIClient::V2::RecommendationsAggregateRequestDataType::RECOMMENDATIONS_AGGREGATE_REQUEST,
  }),
})
p api_instance.aggregate_cost_recommendations(body)
