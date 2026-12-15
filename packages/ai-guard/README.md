# AI Guard

`datadog_api_client-ai_guard`

## Description

Evaluation of LLM interactions for prompt injection, jailbreaks and other threats.

Evaluate LLM interactions for security threats such as prompt injection and jailbreak attempts.

## Installation

```sh
gem install datadog_api_client-ai_guard
```

## Getting Started

```ruby
require 'datadog_api_client/ai_guard'

DatadogAPIClient::Core.configure do |config|
  config.server_variables[:site] = 'datadoghq.eu'
  config.unstable_operations[:"v2.evaluate_ai_guard_request"] = true
end
api_instance = DatadogAPIClient::AiGuard::V2::AIGuardAPI.new
# Define the arguments of the call first.
p api_instance.evaluate_ai_guard_request(body)
```

See the README of `datadog_api_client-core` for authentication, servers, unstable operations and retries.

## Author

support@datadoghq.com
