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
end
api_instance = DatadogAPIClient::ErrorTracking::V2::ErrorTrackingAPI.new
# Define the arguments of the call first.
api_instance.delete_issue_assignee(issue_id)
```

See the README of `datadog_api_client-core` for authentication, servers, unstable operations and retries.

## Author

support@datadoghq.com
