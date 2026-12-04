# Network Monitoring

`datadog_api_client-network_monitoring`

## Description

Network connection and DNS aggregations, and network devices, interfaces and their tags.

The Cloud Network Monitoring API allows you to fetch aggregated connections and DNS traffic with their attributes. See the [Cloud Network Monitoring page](https://docs.datadoghq.com/network_monitoring/cloud_network_monitoring/) and [DNS Monitoring page](https://docs.datadoghq.com/network_monitoring/dns/) for more information.

The Network Device Monitoring API allows you to fetch devices and interfaces and their attributes. See the [Network Device Monitoring page](https://docs.datadoghq.com/network_monitoring/) for more information.

## Installation

```sh
gem install datadog_api_client-network_monitoring
```

## Getting Started

```ruby
require 'datadog_api_client/network_monitoring'

DatadogAPIClient::Core.configure do |config|
  config.server_variables[:site] = 'datadoghq.eu'
end
api_instance = DatadogAPIClient::NetworkMonitoring::V2::CloudNetworkMonitoringAPI.new
p api_instance.get_aggregated_connections()
```

See the README of `datadog_api_client-core` for authentication, servers, unstable operations and retries.

## Author

support@datadoghq.com
