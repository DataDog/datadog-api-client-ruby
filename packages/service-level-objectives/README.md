# Service Level Objectives

`datadog_api_client-service_level_objectives`

## Description

Service level objectives and SLO corrections.

[Service Level Objectives](https://docs.datadoghq.com/monitors/service_level_objectives/#configuration)
(SLOs) are a key part of the site reliability engineering toolkit.
SLOs provide a framework for defining clear targets around application performance,
which ultimately help teams provide a consistent customer experience,
balance feature development with platform stability,
and improve communication with internal and external users.

## Installation

```sh
gem install datadog_api_client-service_level_objectives
```

## Getting Started

```ruby
require 'datadog_api_client/service_level_objectives'

DatadogAPIClient::Core.configure do |config|
  config.server_variables[:site] = 'datadoghq.eu'
  config.unstable_operations[:"v2.create_slo_report_job"] = true
end
api_instance = DatadogAPIClient::ServiceLevelObjectives::V2::ServiceLevelObjectivesAPI.new
# Define the arguments of the call first.
p api_instance.create_slo_report_job(body)
```

See the README of `datadog_api_client-core` for authentication, servers, unstable operations and retries.

## Author

support@datadoghq.com
