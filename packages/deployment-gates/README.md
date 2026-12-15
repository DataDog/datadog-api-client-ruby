# Deployment Gates

`datadog_api_client-deployment_gates`

## Description

Deployment gates and their rules and evaluations.

Manage Deployment Gates using this API to reduce the likelihood and impact of incidents caused by deployments. See the [Deployment Gates documentation](https://docs.datadoghq.com/deployment_gates/) for more information.

## Installation

```sh
gem install datadog_api_client-deployment_gates
```

## Getting Started

```ruby
require 'datadog_api_client/deployment_gates'

DatadogAPIClient::Core.configure do |config|
  config.server_variables[:site] = 'datadoghq.eu'
end
api_instance = DatadogAPIClient::DeploymentGates::V2::DeploymentGatesAPI.new
# Define the arguments of the call first.
p api_instance.create_deployment_gate(body)
```

See the README of `datadog_api_client-core` for authentication, servers, unstable operations and retries.

## Author

support@datadoghq.com
