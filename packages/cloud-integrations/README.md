# Cloud Provider Integrations

`datadog_api_client-cloud_integrations`

## Description

AWS, Azure, Google Cloud and Oracle Cloud integrations, including the Cloud Cost configuration of AWS accounts.

Configure your Datadog-AWS integration directly through the Datadog API.
For more information, see the [AWS integration page](https://docs.datadoghq.com/integrations/amazon_web_services).

Configure your Datadog-AWS-Logs integration directly through Datadog API.
For more information, see the [AWS integration page](https://docs.datadoghq.com/integrations/amazon_web_services/#log-collection).

Configure your Datadog-Google Cloud Platform (GCP) integration directly
through the Datadog API. Read more about the [Datadog-Google Cloud Platform integration](https://docs.datadoghq.com/integrations/google_cloud_platform).

Auto-generated tag OCI Integration

## Installation

```sh
gem install datadog_api_client-cloud_integrations
```

## Getting Started

```ruby
require 'datadog_api_client/cloud_integrations'

DatadogAPIClient::Core.configure do |config|
  config.server_variables[:site] = 'datadoghq.eu'
end
api_instance = DatadogAPIClient::CloudIntegrations::V2::AWSIntegrationAPI.new
# Define the arguments of the call first.
p api_instance.create_aws_account(body)
```

See the README of `datadog_api_client-core` for authentication, servers, unstable operations and retries.

## Author

support@datadoghq.com
