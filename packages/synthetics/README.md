# Synthetic Monitoring

`datadog_api_client-synthetics`

## Description

Synthetic tests, global variables, private locations, results and DEM journeys.

Manage Digital Experience Monitoring journeys.

Synthetic tests use simulated requests and actions so you can monitor the availability and performance of systems and applications. Datadog supports the following types of synthetic tests:
- [API tests](https://docs.datadoghq.com/synthetics/api_tests/)
- [Browser tests](https://docs.datadoghq.com/synthetics/browser_tests)
- [Network Path tests](https://docs.datadoghq.com/synthetics/network_path_tests/)
- [Mobile Application tests](https://docs.datadoghq.com/synthetics/mobile_app_testing)
You can use the Datadog API to create, manage, and organize tests and test suites programmatically.
For more information, see the [Synthetic Monitoring documentation](https://docs.datadoghq.com/synthetics/).

## Installation

```sh
gem install datadog_api_client-synthetics
```

## Getting Started

```ruby
require 'datadog_api_client/synthetics'

DatadogAPIClient::Core.configure do |config|
  config.server_variables[:site] = 'datadoghq.eu'
end
api_instance = DatadogAPIClient::Synthetics::V2::DEMAPI.new
# Define the arguments of the call first.
p api_instance.batch_get_journeys_by_test_suite_i_ds(body)
```

See the README of `datadog_api_client-core` for authentication, servers, unstable operations and retries.

## Author

support@datadoghq.com
