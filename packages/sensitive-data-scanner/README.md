# Sensitive Data Scanner

`datadog_api_client-sensitive_data_scanner`

## Description

Scanning groups, rules and standard patterns.

Create, update, delete, and retrieve sensitive data scanner groups and rules. See the [Sensitive Data Scanner page](https://docs.datadoghq.com/sensitive_data_scanner/) for more information.

## Installation

```sh
gem install datadog_api_client-sensitive_data_scanner
```

## Getting Started

```ruby
require 'datadog_api_client/sensitive_data_scanner'

DatadogAPIClient::Core.configure do |config|
  config.server_variables[:site] = 'datadoghq.eu'
end
api_instance = DatadogAPIClient::SensitiveDataScanner::V2::SensitiveDataScannerAPI.new
# Define the arguments of the call first.
p api_instance.create_scanning_group(body)
```

See the README of `datadog_api_client-core` for authentication, servers, unstable operations and retries.

## Author

support@datadoghq.com
