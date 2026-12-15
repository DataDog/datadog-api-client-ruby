# Experiments

`datadog_api_client-experiments`

## Description

Experiments, metrics, subject types, SQL models and protocols.

Create and manage experiments, metrics, subject types, SQL models, and protocols.

## Installation

```sh
gem install datadog_api_client-experiments
```

## Getting Started

```ruby
require 'datadog_api_client/experiments'

DatadogAPIClient::Core.configure do |config|
  config.server_variables[:site] = 'datadoghq.eu'
end
api_instance = DatadogAPIClient::Experiments::V2::ExperimentsAPI.new
# Define the arguments of the call first.
p api_instance.archive_experiment_protocol(protocol_id)
```

See the README of `datadog_api_client-core` for authentication, servers, unstable operations and retries.

## Author

support@datadoghq.com
