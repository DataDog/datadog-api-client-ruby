# Delivery Performance

`datadog_api_client-delivery_performance`

## Description

Deployment and incident events for DORA metrics, and AI Impact.

Search, send, or delete events for Delivery Performance (formerly DORA Metrics) to measure and improve your software delivery performance. See the [Delivery Performance page](https://docs.datadoghq.com/delivery_performance/) for more information.

**Note**: Delivery Performance is not available in the US1-FED site.

## Installation

```sh
gem install datadog_api_client-delivery_performance
```

## Getting Started

```ruby
require 'datadog_api_client/delivery_performance'

DatadogAPIClient::Core.configure do |config|
  config.server_variables[:site] = 'datadoghq.eu'
end
api_instance = DatadogAPIClient::DeliveryPerformance::V2::DeliveryPerformanceAPI.new
# Define the arguments of the call first.
api_instance.create_ai_impact_user_activity(body)
```

See the README of `datadog_api_client-core` for authentication, servers, unstable operations and retries.

## Author

support@datadoghq.com
