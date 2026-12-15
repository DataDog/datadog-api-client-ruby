# Fleet Automation

`datadog_api_client-fleet_automation`

## Description

Agent configuration and upgrade deployments, schedules and Agent health issues.

List open Agent Health issues across your organization and get an issue with its available remediation. Issues are reported by node Agents, Cluster Agents, and OpenTelemetry collectors. The meaning of `resource_id` depends on `resource_kind`: hostname for `host`, DaemonSet UID for `deployment` (node Agent), cluster UUID for `cluster`, hostname of the host running the Cluster Agent for `cluster_agent`, or OpenTelemetry collector ID for `otel`.

Manage automated deployments across your fleet of hosts.

Fleet Automation provides two types of deployments:

Configuration Deployments (`/configure`):
- Apply configuration file changes to target hosts
- Support merge-patch operations to update specific configuration fields
- Support delete operations to remove configuration files
- Useful for updating Datadog Agent settings, integration configs, and more

Package Upgrade Deployments (`/upgrade`):
- Upgrade the Datadog Agent to specific versions

## Installation

```sh
gem install datadog_api_client-fleet_automation
```

## Getting Started

```ruby
require 'datadog_api_client/fleet_automation'

DatadogAPIClient::Core.configure do |config|
  config.server_variables[:site] = 'datadoghq.eu'
end
api_instance = DatadogAPIClient::FleetAutomation::V2::AgentHealthAPI.new
# Define the arguments of the call first.
p api_instance.get_agent_health_issue(issue_id)
```

See the README of `datadog_api_client-core` for authentication, servers, unstable operations and retries.

## Author

support@datadoghq.com
