# Cloud Cost Management

`datadog_api_client-cloud_cost_management`

## Description

Cloud cost configuration, budgets, tag pipelines, custom costs and optimization.

The Cloud Cost Management API allows you to set up, edit, and delete Cloud Cost Management accounts for AWS, Azure, and Google Cloud. You can query your cost data by using the [Metrics endpoint](https://docs.datadoghq.com/api/latest/metrics/#query-timeseries-data-across-multiple-products) and the `cloud_cost` data source. For more information, see the [Cloud Cost Management documentation](https://docs.datadoghq.com/cloud_cost_management/).

## Installation

```sh
gem install datadog_api_client-cloud_cost_management
```

## Getting Started

```ruby
require 'datadog_api_client/cloud_cost_management'

DatadogAPIClient::Core.configure do |config|
  config.server_variables[:site] = 'datadoghq.eu'
  config.unstable_operations[:"v2.aggregate_cost_recommendations"] = true
end
api_instance = DatadogAPIClient::CloudCostManagement::V2::CloudCostManagementAPI.new
# Define the arguments of the call first.
p api_instance.aggregate_cost_recommendations(body)
```

See the README of `datadog_api_client-core` for authentication, servers, unstable operations and retries.

## Author

support@datadoghq.com
