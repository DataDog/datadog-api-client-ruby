# Incident Response

`datadog_api_client-incident_response`

## Description

Incidents and their configuration, On-Call schedules, escalation policies, routing rules and paging.

Manage incident response, as well as associated attachments, metadata, and todos. See the [Incident Management page](https://docs.datadoghq.com/service_management/incident_management/) for more information.

Configure your [Datadog On-Call](https://docs.datadoghq.com/service_management/on-call/)
directly through the Datadog API.

Trigger and manage [Datadog On-Call](https://docs.datadoghq.com/service_management/on-call/)
pages directly through the Datadog API.

## Installation

```sh
gem install datadog_api_client-incident_response
```

## Getting Started

```ruby
require 'datadog_api_client/incident_response'

DatadogAPIClient::Core.configure do |config|
  config.server_variables[:site] = 'datadoghq.eu'
  config.unstable_operations[:"v2.create_global_incident_handle"] = true
end
api_instance = DatadogAPIClient::IncidentResponse::V2::IncidentsAPI.new
# Define the arguments of the call first.
p api_instance.create_global_incident_handle(body)
```

See the README of `datadog_api_client-core` for authentication, servers, unstable operations and retries.

## Author

support@datadoghq.com
