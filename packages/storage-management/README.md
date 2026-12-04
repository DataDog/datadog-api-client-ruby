# Storage Management

`datadog_api_client-storage_management`

## Description

Storage inventory sync configurations.

Enable Storage Management for S3 buckets, GCS buckets, and Azure containers. Each configuration registers the destination that holds inventory reports for the storage being monitored.

## Installation

```sh
gem install datadog_api_client-storage_management
```

## Getting Started

```ruby
require 'datadog_api_client/storage_management'

DatadogAPIClient::Core.configure do |config|
  config.server_variables[:site] = 'datadoghq.eu'
end
api_instance = DatadogAPIClient::StorageManagement::V2::StorageManagementAPI.new
# Define the arguments of the call first.
api_instance.delete_sync_config(id)
```

See the README of `datadog_api_client-core` for authentication, servers, unstable operations and retries.

## Author

support@datadoghq.com
