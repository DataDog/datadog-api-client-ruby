# Create or update a budget returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
end
api_instance = DatadogAPIClient::V2::CloudCostManagementAPI.new

body = DatadogAPIClient::V2::BudgetWithEntries.new({
  data: DatadogAPIClient::V2::BudgetWithEntriesData.new({
    attributes: DatadogAPIClient::V2::BudgetAttributes.new({
      costs: DatadogAPIClient::V2::BudgetAttributesCosts.new({
        actual: nil,
        amount: nil,
        forecast: nil,
        ootb_forecast: nil,
      }),
      costs_unit: DatadogAPIClient::V2::BudgetAttributesCostsUnit.new({
        id: 42,
      }),
      created_at: 1738258683590,
      created_by: "00000000-0a0a-0a0a-aaa0-00000000000a",
      end_month: 202502,
      entries: [
        DatadogAPIClient::V2::BudgetWithEntriesDataAttributesEntriesItems.new({
          costs: DatadogAPIClient::V2::BudgetWithEntriesDataAttributesEntriesItemsCosts.new({
            actual: nil,
            amount: nil,
            custom_forecast: nil,
            forecast: nil,
            ootb_forecast: nil,
          }),
          tag_filters: [
            DatadogAPIClient::V2::BudgetWithEntriesDataAttributesEntriesItemsTagFiltersItems.new({}),
          ],
        }),
      ],
      id: "00000000-0a0a-0a0a-aaa0-00000000000a",
      metrics_query: "aws.cost.amortized{service:ec2} by {service}",
      name: "my budget",
      org_id: 123,
      start_month: 202501,
      tags: [
        "service",
      ],
      total_amount: 1000,
      updated_at: 1738258683590,
      updated_by: "00000000-0a0a-0a0a-aaa0-00000000000a",
    }),
    id: "00000000-0a0a-0a0a-aaa0-00000000000a",
    type: "",
  }),
  meta: DatadogAPIClient::V2::BudgetWithEntriesMeta.new({
    error: "",
  }),
})
p api_instance.upsert_budget(body)
