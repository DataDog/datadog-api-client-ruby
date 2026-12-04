# Work Management

`datadog_api_client-case_management`

## Description

Work management cases, projects, attributes, case types and change requests.

View and manage work items and projects within Work Management. API paths, resource types, and permissions retain `case` terminology. For more information, see [Work Management](https://docs.datadoghq.com/incident_response/work_management/).

View and configure custom attributes within Work Management. See the [Work Management page](https://docs.datadoghq.com/incident_response/work_management/) for more information.

View and configure work item types within Work Management. See the [Work Management page](https://docs.datadoghq.com/incident_response/work_management/) for more information.

View and manage change requests within Change Management. See the [Case Management page](https://docs.datadoghq.com/service_management/case_management/) for more information.

## Installation

```sh
gem install datadog_api_client-case_management
```

## Getting Started

```ruby
require 'datadog_api_client/case_management'

DatadogAPIClient::Core.configure do |config|
  config.server_variables[:site] = 'datadoghq.eu'
end
api_instance = DatadogAPIClient::CaseManagement::V2::CaseManagementAPI.new
# Define the arguments of the call first.
p api_instance.add_case_insights(case_id, body)
```

See the README of `datadog_api_client-core` for authentication, servers, unstable operations and retries.

## Author

support@datadoghq.com
