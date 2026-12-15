# App and API Protection

`datadog_api_client-app_api_protection`

## Description

App and API Protection WAF rules, exclusion filters and policies.

[Datadog Application Security](https://docs.datadoghq.com/security/application_security/) provides protection against
application-level attacks that aim to exploit code-level vulnerabilities,
such as Server-Side-Request-Forgery (SSRF), SQL injection, Log4Shell, and
Reflected Cross-Site-Scripting (XSS). You can monitor and protect apps
hosted directly on a server, Docker, Kubernetes, Amazon ECS, and (for
supported languages) AWS Fargate.

## Installation

```sh
gem install datadog_api_client-app_api_protection
```

## Getting Started

```ruby
require 'datadog_api_client/app_api_protection'

DatadogAPIClient::Core.configure do |config|
  config.server_variables[:site] = 'datadoghq.eu'
end
api_instance = DatadogAPIClient::AppApiProtection::V2::ApplicationSecurityAPI.new
# Define the arguments of the call first.
p api_instance.create_application_security_waf_custom_rule(body)
```

See the README of `datadog_api_client-core` for authentication, servers, unstable operations and retries.

## Author

support@datadoghq.com
