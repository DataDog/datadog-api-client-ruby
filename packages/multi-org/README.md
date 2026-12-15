# Multi-Organization

`datadog_api_client-multi_org`

## Description

Organization groups, memberships, policies, and connections between organizations.

Manage connections between organizations. Org connections allow for controlled sharing of data between different Datadog organizations. See the [Cross-Organization Visibiltiy](https://docs.datadoghq.com/account_management/org_settings/cross_org_visibility/) page for more information.

Manage organization groups, memberships, policies, policy overrides, and policy configurations.

## Installation

```sh
gem install datadog_api_client-multi_org
```

## Getting Started

```ruby
require 'datadog_api_client/multi_org'

DatadogAPIClient::Core.configure do |config|
  config.server_variables[:site] = 'datadoghq.eu'
end
api_instance = DatadogAPIClient::MultiOrg::V2::OrgConnectionsAPI.new
# Define the arguments of the call first.
p api_instance.create_org_connections(body)
```

See the README of `datadog_api_client-core` for authentication, servers, unstable operations and retries.

## Author

support@datadoghq.com
