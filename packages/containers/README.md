# Container Monitoring

`datadog_api_client-containers`

## Description

Containers and container images.

The Container Images API allows you to query Container Image data for your organization. See the [Container Images View page](https://docs.datadoghq.com/infrastructure/containers/container_images/) for more information.

The Containers API allows you to query container data for your organization.
See the [Container Monitoring page](https://docs.datadoghq.com/containers/) for more information.

Read periodic instance type recommendations for Kubernetes clusters.

## Installation

```sh
gem install datadog_api_client-containers
```

## Getting Started

```ruby
require 'datadog_api_client/containers'

DatadogAPIClient::Core.configure do |config|
  config.server_variables[:site] = 'datadoghq.eu'
end
api_instance = DatadogAPIClient::Containers::V2::ContainerImagesAPI.new
p api_instance.list_container_images()
```

See the README of `datadog_api_client-core` for authentication, servers, unstable operations and retries.

## Author

support@datadoghq.com
