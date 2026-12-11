# CI Visibility

`datadog_api_client-ci_visibility`

## Description

CI pipelines, pipeline events, GitHub accounts and CI job logs.

Manage CI Visibility opt-in status for your GitHub accounts and repositories. See the
[CI Visibility GitHub Actions setup page](https://docs.datadoghq.com/continuous_integration/pipelines/github/)
for more information.

Send CI job logs over HTTP for CI Visibility.

Search or aggregate your CI Visibility pipeline events and send them to your Datadog site over HTTP. See the [CI Pipeline Visibility in Datadog page](https://docs.datadoghq.com/continuous_integration/pipelines/) for more information.

## Installation

```sh
gem install datadog_api_client-ci_visibility
```

## Getting Started

```ruby
require 'datadog_api_client/ci_visibility'

DatadogAPIClient::Core.configure do |config|
  config.server_variables[:site] = 'datadoghq.eu'
end
api_instance = DatadogAPIClient::CiVisibility::V2::CIVisibilityGitHubAccountsAPI.new
p api_instance.list_ci_app_git_hub_accounts()
```

See the README of `datadog_api_client-core` for authentication, servers, unstable operations and retries.

## Author

support@datadoghq.com
