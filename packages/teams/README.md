# Teams

`datadog_api_client-teams`

## Description

Teams, memberships, links and ownership.

View and manage teams within Datadog. See the [Teams page](https://docs.datadoghq.com/account_management/teams/) for more information.

## Installation

```sh
gem install datadog_api_client-teams
```

## Getting Started

```ruby
require 'datadog_api_client/teams'

DatadogAPIClient::Core.configure do |config|
  config.server_variables[:site] = 'datadoghq.eu'
  config.unstable_operations[:"v2.add_member_team"] = true
end
api_instance = DatadogAPIClient::Teams::V2::TeamsAPI.new
# Define the arguments of the call first.
api_instance.add_member_team(super_team_id, body)
```

See the README of `datadog_api_client-core` for authentication, servers, unstable operations and retries.

## Author

support@datadoghq.com
