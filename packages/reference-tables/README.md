# Reference Tables

`datadog_api_client-reference_tables`

## Description

Reference tables and their rows.

View and manage Reference Tables in your organization.

## Installation

```sh
gem install datadog_api_client-reference_tables
```

## Getting Started

```ruby
require 'datadog_api_client/reference_tables'

DatadogAPIClient::Core.configure do |config|
  config.server_variables[:site] = 'datadoghq.eu'
end
api_instance = DatadogAPIClient::ReferenceTables::V2::ReferenceTablesAPI.new
# Define the arguments of the call first.
p api_instance.batch_rows_query(body)
```

See the README of `datadog_api_client-core` for authentication, servers, unstable operations and retries.

## Author

support@datadoghq.com
