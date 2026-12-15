# Host Monitoring

`datadog_api_client-host_monitoring`

## Description

Hosts, host tags and processes.

The processes API allows you to query processes data for your organization. See the [Live Processes page](https://docs.datadoghq.com/infrastructure/process/) for more information.

## Installation

```sh
gem install datadog_api_client-host_monitoring
```

## Getting Started

```ruby
require 'datadog_api_client/host_monitoring'

DatadogAPIClient::Core.configure do |config|
  config.server_variables[:site] = 'datadoghq.eu'
end
api_instance = DatadogAPIClient::HostMonitoring::V2::ProcessesAPI.new
p api_instance.list_processes()
```

See the README of `datadog_api_client-core` for authentication, servers, unstable operations and retries.

## Author

support@datadoghq.com
