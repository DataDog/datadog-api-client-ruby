# Dashboards

`datadog_api_client-dashboards`

## Description

Dashboards, dashboard lists, sharing, secure embeds, powerpacks, annotations, scheduled reports, graph snapshots and Watchdog Explains anomaly investigations.

Add annotations to dashboards and notebooks to mark events such as deployments, incidents, or other notable moments in time.

Interact with your dashboard lists through the API to
organize, find, and share all of your dashboards with your team and
organization.

Manage securely embedded Datadog dashboards. Secure embeds use HMAC-SHA256 signed sessions
for authentication, enabling customers to embed dashboards in their own applications with
server-side auth control. Unlike public dashboards (open URL) or invite dashboards
(email-based access), secure embeds provide programmatic access control.

**Requirements:**
- **Embed** sharing must be enabled under **Organization Settings** > **Public Sharing** > **Shared Dashboards**.
- You need [an API key and an application key](https://docs.datadoghq.com/account_management/api-app-keys/) to interact with these endpoints.

Manage dashboard sharing configurations.

Get usage statistics for the dashboards in your organization, including view
counts, last-edit times, widget counts, and quality scores. See the
[Dashboards documentation](https://docs.datadoghq.com/dashboards/) for more
information.

The Powerpack endpoints allow you to:

- Get a Powerpack
- Create a Powerpack
- Delete a Powerpack
- Get a list of all Powerpacks

The Patch and Delete API methods can only be performed on a Powerpack by
a user who has the powerpack create permission for that specific Powerpack.

Read [Scale Graphing Expertise with Powerpacks](https://docs.datadoghq.com/dashboards/guide/powerpacks-best-practices/) for more information.

Create and manage scheduled reports. A scheduled report renders a dashboard or integration
dashboard on a recurring cadence and delivers it to a set of recipients over email, Slack,
or Microsoft Teams.

The Reporting and Sharing endpoints allow you to create snapshots of graph widgets and other shareable resources.

Extract watermarks embedded in dashboard screenshots to retrieve cached widget state.

Investigate metrics timeseries anomalies and return deterministic findings.

## Installation

```sh
gem install datadog_api_client-dashboards
```

## Getting Started

```ruby
require 'datadog_api_client/dashboards'

DatadogAPIClient::Core.configure do |config|
  config.server_variables[:site] = 'datadoghq.eu'
  config.unstable_operations[:"v2.create_annotation"] = true
end
api_instance = DatadogAPIClient::Dashboards::V2::AnnotationsAPI.new
# Define the arguments of the call first.
p api_instance.create_annotation(body)
```

See the README of `datadog_api_client-core` for authentication, servers, unstable operations and retries.

## Author

support@datadoghq.com
