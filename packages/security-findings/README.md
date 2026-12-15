# Security Findings

`datadog_api_client-security_findings`

## Description

Findings, triage, findings automation rules, vulnerabilities and SBOMs.

Search and triage security findings, create cases and tickets for them, and manage automation rules.

List vulnerabilities and vulnerable assets, get SBOMs, and import vulnerabilities from third-party scanners.

## Installation

```sh
gem install datadog_api_client-security_findings
```

## Getting Started

```ruby
require 'datadog_api_client/security_findings'

DatadogAPIClient::Core.configure do |config|
  config.server_variables[:site] = 'datadoghq.eu'
end
api_instance = DatadogAPIClient::SecurityFindings::V2::SecurityFindingsAPI.new
# Define the arguments of the call first.
p api_instance.attach_case(case_id, body)
```

See the README of `datadog_api_client-core` for authentication, servers, unstable operations and retries.

## Author

support@datadoghq.com
