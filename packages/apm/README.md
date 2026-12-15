# APM

`datadog_api_client-apm`

## Description

Traces, spans, retention filters and span-based metrics.

Observe, troubleshoot, and improve cloud-scale applications with all telemetry in context

Manage configuration of [APM retention filters](https://app.datadoghq.com/apm/traces/retention-filters) for your organization. You need an API and application key with Admin rights to interact with this endpoint. See [retention filters](https://docs.datadoghq.com/tracing/trace_pipeline/trace_retention/#retention-filters) on the Trace Retention page for more information.

Retrieve full or pruned APM traces by trace ID.

Search and aggregate your spans from your Datadog platform over HTTP.

Manage configuration of [span-based metrics](https://app.datadoghq.com/apm/traces/generate-metrics) for your organization. See [Generate Metrics from Spans](https://docs.datadoghq.com/tracing/trace_pipeline/generate_metrics/) for more information.

## Installation

```sh
gem install datadog_api_client-apm
```

## Getting Started

```ruby
require 'datadog_api_client/apm'

DatadogAPIClient::Core.configure do |config|
  config.server_variables[:site] = 'datadoghq.eu'
end
api_instance = DatadogAPIClient::Apm::V2::APMAPI.new
# Define the arguments of the call first.
p api_instance.get_service_list(filter_env)
```

See the README of `datadog_api_client-core` for authentication, servers, unstable operations and retries.

## Author

support@datadoghq.com
