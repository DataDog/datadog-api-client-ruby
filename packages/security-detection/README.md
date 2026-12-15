# Security Detection

`datadog_api_client-security_detection`

## Description

Detection rules, signals, suppressions, security filters, notification rules, historical detections, entity risk scores and threat intelligence.

Retrieves security risk scores for entities in your organization.

Create and manage your security rules, signals, filters, and more. See the [Datadog Security page](https://docs.datadoghq.com/security/) for more information.

Ingest and manage threat intelligence data for security enrichment and investigation.

## Installation

```sh
gem install datadog_api_client-security_detection
```

## Getting Started

```ruby
require 'datadog_api_client/security_detection'

DatadogAPIClient::Core.configure do |config|
  config.server_variables[:site] = 'datadoghq.eu'
  config.unstable_operations[:"v2.get_entity_risk_contributors"] = true
end
api_instance = DatadogAPIClient::SecurityDetection::V2::EntityRiskScoresAPI.new
# Define the arguments of the call first.
p api_instance.get_entity_risk_contributors(entity_id)
```

See the README of `datadog_api_client-core` for authentication, servers, unstable operations and retries.

## Author

support@datadoghq.com
