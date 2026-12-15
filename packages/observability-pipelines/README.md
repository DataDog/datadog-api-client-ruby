# Observability Pipelines

`datadog_api_client-observability_pipelines`

## Description

Observability Pipelines configurations.

Observability Pipelines allows you to collect and process logs within your own infrastructure, and then route them to downstream integrations.

## Installation

```sh
gem install datadog_api_client-observability_pipelines
```

## Getting Started

```ruby
require 'datadog_api_client/observability_pipelines'

DatadogAPIClient::Core.configure do |config|
  config.server_variables[:site] = 'datadoghq.eu'
end
api_instance = DatadogAPIClient::ObservabilityPipelines::V2::ObservabilityPipelinesAPI.new
# Define the arguments of the call first.
p api_instance.create_pipeline(body)
```

See the README of `datadog_api_client-core` for authentication, servers, unstable operations and retries.

## Author

support@datadoghq.com
