# Bits AI

`datadog_api_client-bits_ai`

## Description

Bits AI SRE investigations, and Bits Security Analyst investigations of Cloud SIEM signals.

Use the Bits AI endpoints to retrieve AI-powered investigations.

Use the Bits Security Analyst endpoints to start investigations of your Cloud SIEM signals, find their
investigations, read an investigation's verdict and findings, and count investigations.

## Installation

```sh
gem install datadog_api_client-bits_ai
```

## Getting Started

```ruby
require 'datadog_api_client/bits_ai'

DatadogAPIClient::Core.configure do |config|
  config.server_variables[:site] = 'datadoghq.eu'
end
api_instance = DatadogAPIClient::BitsAi::V2::BitsAIAPI.new
# Define the arguments of the call first.
p api_instance.get_investigation(id)
```

See the README of `datadog_api_client-core` for authentication, servers, unstable operations and retries.

## Author

support@datadoghq.com
