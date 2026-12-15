# Saved Widgets

`datadog_api_client-widgets`

## Description

Saved widgets for reports and analytics, selected by experience type.

Create, read, update, and delete saved widgets. Widgets are reusable
visualization components stored independently from any dashboard or notebook,
partitioned by experience type and identified by a UUID.

## Installation

```sh
gem install datadog_api_client-widgets
```

## Getting Started

```ruby
require 'datadog_api_client/widgets'

DatadogAPIClient::Core.configure do |config|
  config.server_variables[:site] = 'datadoghq.eu'
end
api_instance = DatadogAPIClient::Widgets::V2::WidgetsAPI.new
# Define the arguments of the call first.
p api_instance.create_widget(experience_type, body)
```

See the README of `datadog_api_client-core` for authentication, servers, unstable operations and retries.

## Author

support@datadoghq.com
