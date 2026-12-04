# Cloud Security

`datadog_api_client-cloud_security`

## Description

Misconfigurations, compliance frameworks, agentless scanning, CSM agents, coverage analysis, ownership and settings.

Datadog Agentless Scanning provides visibility into risks and vulnerabilities
within your hosts, running containers, and serverless functions—all without
requiring teams to install Agents on every host or where Agents cannot be installed.
Agentless offers also Sensitive Data Scanning capabilities on your storage.
Go to https://www.datadoghq.com/blog/agentless-scanning/ to learn more.

Datadog Cloud Security Misconfigurations provides aggregated views of
compliance rules and findings across your cloud resources, helping you assess
posture against industry frameworks (such as HIPAA, SOC 2, ISO 27001) and custom
frameworks. Learn more at https://docs.datadoghq.com/security/cloud_security_management/misconfigurations/#maintain-compliance-with-industry-frameworks-and-benchmarks.

Datadog Cloud Security Management (CSM) delivers real-time threat detection
and continuous configuration audits across your entire cloud infrastructure,
all in a unified view for seamless collaboration and faster remediation.
Go to https://docs.datadoghq.com/security/cloud_security_management to learn more

Datadog Cloud Security Management (CSM) delivers real-time threat detection
and continuous configuration audits across your entire cloud infrastructure,
all in a unified view for seamless collaboration and faster remediation.
Go to https://docs.datadoghq.com/security/cloud_security_management to learn more.

Datadog Cloud Security Management (CSM) Ownership infers the most likely owner
for a cloud resource by combining ownership signals from across the platform,
and lets you review the inference, inspect its evidence, and submit feedback to
persist, override, or correct the inferred owner.
For more information, see [Cloud Security Management](https://docs.datadoghq.com/security/cloud_security_management).

Datadog Cloud Security Management (CSM) Settings APIs allow you to list and filter
your cloud hosts monitored by CSM, covering both agentless and agent-based discovery.
For more information, see [Cloud Security Management](https://docs.datadoghq.com/security/cloud_security_management).

## Installation

```sh
gem install datadog_api_client-cloud_security
```

## Getting Started

```ruby
require 'datadog_api_client/cloud_security'

DatadogAPIClient::Core.configure do |config|
  config.server_variables[:site] = 'datadoghq.eu'
end
api_instance = DatadogAPIClient::CloudSecurity::V2::AgentlessScanningAPI.new
# Define the arguments of the call first.
p api_instance.create_aws_on_demand_task(body)
```

See the README of `datadog_api_client-core` for authentication, servers, unstable operations and retries.

## Author

support@datadoghq.com
