# Usage and Billing

`datadog_api_client-usage_metering`

## Description

Usage metering, cost attribution, seat assignment and the product SKU catalog.

Look up the Datadog SKUs that are generally available, together with the public list
prices, allotments, and tiered pricing that apply to them on a given date.

The seats API allows you to view, assign, and unassign seats for your organization.

The usage metering API allows you to get hourly, daily, and
monthly usage across multiple facets of Datadog.
This API is available to all Pro and Enterprise customers.

**Note**: Usage data is delayed by up to 72 hours from when it was incurred.
It is retained for 15 months.

You can retrieve up to 24 hours of hourly usage data for multiple organizations,
and up to two months of hourly usage data for a single organization in one request.
Learn more on the [usage details documentation](https://docs.datadoghq.com/account_management/billing/usage_details/).

## Installation

```sh
gem install datadog_api_client-usage_metering
```

## Getting Started

```ruby
require 'datadog_api_client/usage_metering'

DatadogAPIClient::Core.configure do |config|
  config.server_variables[:site] = 'datadoghq.eu'
  config.unstable_operations[:"v2.list_product_catalog_sk_us"] = true
end
api_instance = DatadogAPIClient::UsageMetering::V2::ProductCatalogAPI.new
# Define the arguments of the call first.
p api_instance.list_product_catalog_sk_us(version)
```

See the README of `datadog_api_client-core` for authentication, servers, unstable operations and retries.

## Author

support@datadoghq.com
