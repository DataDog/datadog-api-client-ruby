# Feature Flags

`datadog_api_client-feature_flags`

## Description

Feature flags, environments and allocations.

Manage feature flags, environments, and approval suggestions.

## Installation

```sh
gem install datadog_api_client-feature_flags
```

## Getting Started

```ruby
require 'datadog_api_client/feature_flags'

DatadogAPIClient::Core.configure do |config|
  config.server_variables[:site] = 'datadoghq.eu'
end
api_instance = DatadogAPIClient::FeatureFlags::V2::FeatureFlagsAPI.new
# Define the arguments of the call first.
p api_instance.apply_flag_suggestion(suggestion_id)
```

See the README of `datadog_api_client-core` for authentication, servers, unstable operations and retries.

## Author

support@datadoghq.com
