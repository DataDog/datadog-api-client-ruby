# Error Tracking

`datadog_api_client-error_tracking`

## Description

Error Tracking issues.

View and manage issues within Error Tracking. See the [Error Tracking page](https://docs.datadoghq.com/error_tracking/) for more information.

## Installation

```sh
gem install datadog_api_client-error_tracking
```

## Getting Started

```ruby
require 'datadog_api_client/error_tracking'

DatadogAPIClient::Core.configure do |config|
  config.server_variables[:site] = 'datadoghq.eu'
  config.unstable_operations[:"v2.add_error_tracking_issue_team_owner"] = true
end
api_instance = DatadogAPIClient::ErrorTracking::V2::ErrorTrackingAPI.new
# Define the arguments of the call first.
p api_instance.add_error_tracking_issue_team_owner(issue_id, body)
```

See the README of `datadog_api_client-core` for authentication, servers, unstable operations and retries.

## Author

support@datadoghq.com
