# Test Optimization

`datadog_api_client-test_optimization`

## Description

Test events, Test Optimization settings and code coverage summaries.

Search or aggregate your CI Visibility test events over HTTP. See the [Test Visibility in Datadog page](https://docs.datadoghq.com/tests/) for more information.

Retrieve and analyze code coverage data from Code Coverage. See the [Code Coverage page](https://docs.datadoghq.com/code_coverage/) for more information.

Search and manage flaky tests through Test Optimization. See the [Test Optimization page](https://docs.datadoghq.com/tests/) for more information.

## Installation

```sh
gem install datadog_api_client-test_optimization
```

## Getting Started

```ruby
require 'datadog_api_client/test_optimization'

DatadogAPIClient::Core.configure do |config|
  config.server_variables[:site] = 'datadoghq.eu'
end
api_instance = DatadogAPIClient::TestOptimization::V2::CIVisibilityTestsAPI.new
# Define the arguments of the call first.
p api_instance.aggregate_ci_app_test_events(body)
```

See the README of `datadog_api_client-core` for authentication, servers, unstable operations and retries.

## Author

support@datadoghq.com
