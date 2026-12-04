# Metrics

`datadog_api_client-metrics`

## Description

Metric submission, queries, metadata, tag configurations and service checks.

The metrics endpoint allows you to:

- Post metrics data so it can be graphed on Datadog’s dashboards
- Query metrics from any time period (timeseries and scalar)
- Modify tag configurations for metrics
- View tags and volumes for metrics

**Note**: A graph can only contain a set number of points
and as the timeframe over which a metric is viewed increases,
aggregation between points occurs to stay below that set number.

The Post, Patch, and Delete `manage_tags` API methods can only be performed by
a user who has the `Manage Tags for Metrics` permission.

See the [Metrics page](https://docs.datadoghq.com/metrics/) for more information.

## Installation

```sh
gem install datadog_api_client-metrics
```

## Getting Started

```ruby
require 'datadog_api_client/metrics'

DatadogAPIClient::Core.configure do |config|
  config.server_variables[:site] = 'datadoghq.eu'
end
api_instance = DatadogAPIClient::Metrics::V2::MetricsAPI.new
# Define the arguments of the call first.
p api_instance.create_derived_metric(body)
```

See the README of `datadog_api_client-core` for authentication, servers, unstable operations and retries.

## Author

support@datadoghq.com
