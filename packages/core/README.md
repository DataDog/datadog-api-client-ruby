# DatadogAPIClient::Core

This gem is the runtime core of the Datadog Ruby client packages: configuration, authentication, HTTP, retries,
compression, servers, errors, pagination and serialization. Each client package requires it; add it together with the
packages of the APIs you use.

## Usage

```ruby
require 'datadog_api_client/core'
```

The client packages build on the configuration and client of this gem:

```ruby
DatadogAPIClient::Core.configure do |config|
  config.server_variables[:site] = 'datadoghq.eu'
end
```

or, for a client of its own:

```ruby
config = DatadogAPIClient::Core::Configuration.new
client = DatadogAPIClient::Core::APIClient.new(config)
```

Pass `client` to the API constructors of a client package's `V1` or `V2` namespace.

The default configuration of this gem is a different object from `DatadogAPIClient.configure` of the
`datadog_api_client` gem. Settings made on one don't reach calls through the other, so configure the client packages
through `DatadogAPIClient::Core.configure`.

### Authentication

`DatadogAPIClient::Core::Configuration.new` reads the API keys from these environment variables:

- `DD_API_KEY` for `apiKeyAuth`
- `DD_APP_KEY` for `appKeyAuth`

To provide your own credentials, set them in the configuration:

```ruby
DatadogAPIClient::Core.configure do |config|
  config.api_key = ENV['NON_STANDARD_NAME_FOR_DD_API_KEY']
  config.application_key = ENV['NON_STANDARD_NAME_FOR_DD_APP_KEY']
end
```

### Unstable (Beta) Endpoints

The client packages include access to Datadog API endpoints while they are in an unstable state and may undergo
breaking changes. An extra configuration step is required to enable these endpoints:

```ruby
DatadogAPIClient::Core.configure do |config|
  config.unstable_operations[:'<api_version>.<unstable_operation_id>'] = true
end
```

where `<api_version>` is `v1` or `v2` and `<unstable_operation_id>` is the name of the method used to interact with
that endpoint. `unstable_operations` starts empty and records any key, so a mistyped key isn't reported until the call
fails with `Unstable operation '<api_version>.<unstable_operation_id>' is disabled`.

### Changing Server

When talking to a different server, like the `eu` instance, change the `server_variables` on your configuration object:

```ruby
config = DatadogAPIClient::Core::Configuration.new
config.server_variables[:site] = "datadoghq.eu"
client = DatadogAPIClient::Core::APIClient.new(config)
```

The `DD_SITE` environment variable sets it in `DatadogAPIClient::Core::Configuration.new`.

#### Changing Server on operations

Some operations use servers of their own, which their client package supplies. To select another of them, or change
their variables, set `server_operation_index` or `server_operation_variables`, keyed
`:'<api_version>.<operation_id>'`:

```ruby
config.server_operation_index[:'<api_version>.<operation_id>'] = 1
config.server_operation_variables[:'<api_version>.<operation_id>'] = {site: "datadoghq.eu"}
```

### User-Agent

Each request sends `datadog-api-client-ruby/<package>/<version>` before the client's `User-Agent`, which defaults to
`core/<core version> (ruby <version>; os <os>; arch <arch>; httparty-version <version>)`. Replacing it with
`client.user_agent = ...` keeps the package token.

### Disable compressed payloads

If you want to disable GZIP compressed responses, set the `compress` flag
on your configuration object:

```ruby
config.compress = false
```

### Enable requests logging

If you want to enable requests logging, set the `debugging` flag
on your configuration object:

```ruby
config.debugging = true
```

### Configure proxy

You can configure the client to use proxy by setting `http_proxyaddr` and `http_proxyport` keys on configuration object:

```ruby
config.http_proxyaddr = '127.0.0.1'
config.http_proxyport = '3128'
```

### Retry

To enable the client to retry when rate limited (status 429) or status 500 and above:

```ruby
config.enable_retry = true
```

The interval between 2 retry attempts will be the value of the `x-ratelimit-reset` response header when available.
If not, it will be:

```ruby
(config.backoff_multiplier ** current_retry_count) * config.backoff_base
```

The maximum number of retry attempts is `3` by default and can be modified with `config.max_retries`.

## Generated-code surface

These methods and classes are called by the generated client packages. They keep backward compatibility within a major
version of this gem:

- `APIClient.default`, `#call_api`, `#select_header_accept`, `#select_header_content_type`,
  `#build_collection_param`, `#object_to_http_body` and `#get_attribute_from_path`;
- `APIError` and `UnparsedObject`;
- `Configuration#unstable_operations`, `#logger`, `#debugging` and `#client_side_validation`;
- marked `@api private` and not meant for direct use: `APIClient#build_request`, `#build_request_url`, `#deserialize`,
  `#convert_to_type` and `#set_attribute_from_path`, and `Configuration#base_url`.

## Author

support@datadoghq.com
