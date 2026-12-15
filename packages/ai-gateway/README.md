# AI Gateway

`datadog_api_client-ai_gateway`

## Description

AI Gateway providers, routing, access, budgets, rate limits and data capture.

AI Gateway routes your applications' LLM requests to the model providers you connect, and
applies your organization's routing, access, spending, rate limit, and data capture rules.

These endpoints allow you to configure:

- Providers: the model providers your organization connects, and the models and pricing each offers.
- Routing rules: the named routes your applications call, and the models that serve each one.
- Access: inbound routing policies and model groups that decide who can use which models.
- Budgets and rate limits: spending caps and request limits, and their current usage.
- Data capture and governance: what request data is recorded, and organization-wide controls.

## Installation

```sh
gem install datadog_api_client-ai_gateway
```

## Getting Started

```ruby
require 'datadog_api_client/ai_gateway'

DatadogAPIClient::Core.configure do |config|
  config.server_variables[:site] = 'datadoghq.eu'
  config.unstable_operations[:"v2.bulk_create_ai_gateway_models"] = true
end
api_instance = DatadogAPIClient::AiGateway::V2::AIGatewayAPI.new
# Define the arguments of the call first.
p api_instance.bulk_create_ai_gateway_models(provider_id, body)
```

See the README of `datadog_api_client-core` for authentication, servers, unstable operations and retries.

## Author

support@datadoghq.com
