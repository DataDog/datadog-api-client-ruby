# Product Analytics

`datadog_api_client-product_analytics`

## Description

Product Analytics queries and audience management.

Send server-side events to Product Analytics. Server-Side Events Ingestion allows you to collect custom events
from any server-side source, and retains events for 15 months. Server-side events are helpful for understanding
causes of a funnel drop-off which are external to the client-side (for example, payment processing error).

**Note**: Sending server-side events impacts billing. Review the [pricing page](https://www.datadoghq.com/pricing/?product=product-analytics#products)
and contact your Customer Success Manager for more information.

Auto-generated tag Rum Audience Management

## Installation

```sh
gem install datadog_api_client-product_analytics
```

## Getting Started

```ruby
require 'datadog_api_client/product_analytics'

DatadogAPIClient::Core.configure do |config|
  config.server_variables[:site] = 'datadoghq.eu'
  config.unstable_operations[:"v2.query_product_analytics_journey_funnel"] = true
end
api_instance = DatadogAPIClient::ProductAnalytics::V2::ProductAnalyticsAPI.new
# Define the arguments of the call first.
p api_instance.query_product_analytics_journey_funnel(body)
```

See the README of `datadog_api_client-core` for authentication, servers, unstable operations and retries.

## Author

support@datadoghq.com
