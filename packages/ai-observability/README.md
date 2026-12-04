# Agent Observability

`datadog_api_client-ai_observability`

## Description

LLM and agent observability and Model Lab experiment tracking.

Manage Agent Observability spans, data, projects, datasets, dataset records, experiments, prompts, and annotations.

Manage Model Lab projects, runs, artifacts, and facets for ML experiment tracking.

## Installation

```sh
gem install datadog_api_client-ai_observability
```

## Getting Started

```ruby
require 'datadog_api_client/ai_observability'

DatadogAPIClient::Core.configure do |config|
  config.server_variables[:site] = 'datadoghq.eu'
  config.unstable_operations[:"v2.aggregate_llm_obs_experimentation"] = true
end
api_instance = DatadogAPIClient::AiObservability::V2::AgentObservabilityAPI.new
# Define the arguments of the call first.
p api_instance.aggregate_llm_obs_experimentation(body)
```

See the README of `datadog_api_client-core` for authentication, servers, unstable operations and retries.

## Author

support@datadoghq.com
