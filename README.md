# datadog-api-client-ruby (split packages)

This branch holds the Ruby client for the [Datadog API](https://docs.datadoghq.com/api/) split into one gem per product package, generated from Datadog's public OpenAPI specifications by internal tooling. The monolithic `datadog_api_client` gem stays on `master`.

## Layout

- `packages/core` is the `datadog_api_client-core` gem: configuration, the API client, retries and the model base classes. It holds no API.
- `packages/<package>` is the `datadog_api_client-<package>` gem, such as `datadog_api_client-monitors`. Its APIs and models live under `DatadogAPIClient::<Package>::V1` and `DatadogAPIClient::<Package>::V2`, and it depends on the core only.
- `package-mapping.json` maps every monolith operation, such as `v1.MonitorsAPI.create_monitor`, to its gem, namespace, class and method.

Each gem is versioned on its own, in its `version.rb`.

## Contributing

The code on this branch is generated: don't edit it by hand. Changes to the APIs come from Datadog's OpenAPI specifications, and generated pull requests are opened against this branch by internal tooling. Changes to the branch's tooling, such as CI, are welcome as pull requests.

## License

[Apache License, v2.0](LICENSE)
