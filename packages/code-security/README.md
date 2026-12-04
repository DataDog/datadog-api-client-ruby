# Code Security

`datadog_api_client-code_security`

## Description

Static analysis rulesets and analysis server.

Manage the configuration of Code Security, such as custom IaC (Infrastructure as Code) rules written in Rego.
See [Code Security](https://docs.datadoghq.com/security/code_security/) for more information.

API for static analysis

## Installation

```sh
gem install datadog_api_client-code_security
```

## Getting Started

```ruby
require 'datadog_api_client/code_security'

DatadogAPIClient::Core.configure do |config|
  config.server_variables[:site] = 'datadoghq.eu'
  config.unstable_operations[:"v2.create_security_ia_c_custom_rule"] = true
end
api_instance = DatadogAPIClient::CodeSecurity::V2::CodeSecurityAPI.new
# Define the arguments of the call first.
p api_instance.create_security_ia_c_custom_rule(body)
```

See the README of `datadog_api_client-core` for authentication, servers, unstable operations and retries.

## Author

support@datadoghq.com
