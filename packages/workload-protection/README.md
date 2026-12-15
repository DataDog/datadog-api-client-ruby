# Workload Protection

`datadog_api_client-workload_protection`

## Description

Workload Protection agent rules and policies.

Workload Protection monitors file, network, and process activity across your environment to detect real-time threats to your infrastructure. See [Workload Protection](https://docs.datadoghq.com/security/workload_protection/) for more information on setting up Workload Protection.

**Note**: The `/api/v2/security_monitoring/cloud_workload_security` endpoints are deprecated. Use the `/api/v2/remote_config/products/cws` endpoints on all sites, including US1-FED.

## Installation

```sh
gem install datadog_api_client-workload_protection
```

## Getting Started

```ruby
require 'datadog_api_client/workload_protection'

DatadogAPIClient::Core.configure do |config|
  config.server_variables[:site] = 'datadoghq.eu'
end
api_instance = DatadogAPIClient::WorkloadProtection::V2::CSMThreatsAPI.new
# Define the arguments of the call first.
p api_instance.create_csm_threats_agent_policy(body)
```

See the README of `datadog_api_client-core` for authentication, servers, unstable operations and retries.

## Author

support@datadoghq.com
