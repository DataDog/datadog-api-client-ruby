# DDSQL

`datadog_api_client-ddsql`

## Description

DDSQL tabular queries.

Execute DDSQL queries against the Datadog data catalog and poll for their results.
Queries are dispatched asynchronously: the initial request may return a `running` state with
a `query_id`, and clients poll the fetch endpoint until the response transitions to
`completed` with a column-major result set.

## Installation

```sh
gem install datadog_api_client-ddsql
```

## Getting Started

```ruby
require 'datadog_api_client/ddsql'

DatadogAPIClient::Core.configure do |config|
  config.server_variables[:site] = 'datadoghq.eu'
end
api_instance = DatadogAPIClient::Ddsql::V2::DDSQLAPI.new
# Define the arguments of the call first.
p api_instance.execute_ddsql_tabular_query(body)
```

See the README of `datadog_api_client-core` for authentication, servers, unstable operations and retries.

## Author

support@datadoghq.com
