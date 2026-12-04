# Device Monitoring

`datadog_api_client-device_monitoring`

## Description

End-user devices reported by the Datadog Agent, with their health, hardware and connectivity attributes.

Inspect devices reported by the Datadog Agent on end-user laptops, desktops,
and mobile devices, including their health, hardware, and connectivity attributes.

## Installation

```sh
gem install datadog_api_client-device_monitoring
```

## Getting Started

```ruby
require 'datadog_api_client/device_monitoring'

DatadogAPIClient::Core.configure do |config|
  config.server_variables[:site] = 'datadoghq.eu'
  config.unstable_operations[:"v2.get_eudm_device"] = true
end
api_instance = DatadogAPIClient::DeviceMonitoring::V2::EndUserDeviceMonitoringAPI.new
# Define the arguments of the call first.
p api_instance.get_eudm_device(device_id)
```

See the README of `datadog_api_client-core` for authentication, servers, unstable operations and retries.

## Author

support@datadoghq.com
