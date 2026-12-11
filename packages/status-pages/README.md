# Status Pages

`datadog_api_client-status_pages`

## Description

Status pages, components, degradations, maintenances, their templates and email access policies.

Manage your status pages and communicate service disruptions to stakeholders via Datadog's API. See the [Status Pages documentation](https://docs.datadoghq.com/incident_response/status_pages/) for more information.

## Installation

```sh
gem install datadog_api_client-status_pages
```

## Getting Started

```ruby
require 'datadog_api_client/status_pages'

DatadogAPIClient::Core.configure do |config|
  config.server_variables[:site] = 'datadoghq.eu'
end
api_instance = DatadogAPIClient::StatusPages::V2::StatusPagesAPI.new
# Define the arguments of the call first.
p api_instance.create_backfilled_degradation(page_id, body)
```

See the README of `datadog_api_client-core` for authentication, servers, unstable operations and retries.

## Author

support@datadoghq.com
