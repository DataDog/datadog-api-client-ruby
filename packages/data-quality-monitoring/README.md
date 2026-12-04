# Data Quality Monitoring

`datadog_api_client-data_quality_monitoring`

## Description

Data Observability monitor runs.

Manage and run data observability monitors.

## Installation

```sh
gem install datadog_api_client-data_quality_monitoring
```

## Getting Started

```ruby
require 'datadog_api_client/data_quality_monitoring'

DatadogAPIClient::Core.configure do |config|
  config.server_variables[:site] = 'datadoghq.eu'
  config.unstable_operations[:"v2.get_data_observability_monitor_run_status"] = true
end
api_instance = DatadogAPIClient::DataQualityMonitoring::V2::DataObservabilityAPI.new
# Define the arguments of the call first.
p api_instance.get_data_observability_monitor_run_status(run_id)
```

See the README of `datadog_api_client-core` for authentication, servers, unstable operations and retries.

## Author

support@datadoghq.com
