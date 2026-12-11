# Notebooks

`datadog_api_client-notebooks`

## Description

Notebooks.

Interact with your notebooks through the API to make it easier to organize, find, and
share all of your notebooks with your team and organization. For more information, see the
[Notebooks documentation](https://docs.datadoghq.com/notebooks/).

## Installation

```sh
gem install datadog_api_client-notebooks
```

## Getting Started

```ruby
require 'datadog_api_client/notebooks'

DatadogAPIClient::Core.configure do |config|
  config.server_variables[:site] = 'datadoghq.eu'
end
api_instance = DatadogAPIClient::Notebooks::V1::NotebooksAPI.new
# Define the arguments of the call first.
p api_instance.create_notebook(body)
```

See the README of `datadog_api_client-core` for authentication, servers, unstable operations and retries.

## Author

support@datadoghq.com
