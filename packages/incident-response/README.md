# Incident Response

`datadog_api_client-incident_response`

## Description

Incidents and their configuration, On-Call schedules, escalation policies, routing rules and paging.

Manage incident response, as well as associated attachments, metadata, and todos. See the [Incident Management page](https://docs.datadoghq.com/service_management/incident_management/) for more information.

Configure your [Datadog On-Call](https://docs.datadoghq.com/service_management/on-call/)
directly through the Datadog API.

Trigger and manage [Datadog On-Call](https://docs.datadoghq.com/service_management/on-call/)
pages directly through the Datadog API.

**Note**: On-Call Paging endpoints use a dedicated On-Call host for each Datadog site, not your organization's custom subdomain or the `api.` domain. Send all On-Call Paging requests, including requests to create a page, to the On-Call host for your site, such as `navy.oncall.datadoghq.com` for US1. The endpoint URLs on this page show the host for the site you select.

The host only determines which Datadog site receives the request. Your access token determines which organization the request applies to.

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
