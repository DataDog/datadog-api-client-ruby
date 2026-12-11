# -*- encoding: utf-8 -*-

require_relative "lib/datadog_api_client/core/version"

Gem::Specification.new do |spec|
  spec.name        = "datadog_api_client-core"
  spec.version     = DatadogAPIClient::Core::VERSION
  spec.platform    = Gem::Platform::RUBY
  spec.authors     = ["Datadog, Inc."]
  spec.email       = ["support@datadoghq.com"]
  spec.homepage    = "https://github.com/DataDog/datadog-api-client-ruby"
  spec.summary     = "Datadog API client runtime core"
  spec.description = "Configuration, authentication, HTTP, retries and serialization shared by the Datadog API client packages."
  spec.license     = "Apache-2.0"
  spec.required_ruby_version = ">= 2.5"

  spec.metadata = {
    "homepage_uri"      => "https://datadoghq.com/",
    "bug_tracker_uri"   => "https://github.com/DataDog/datadog-api-client-ruby/issues",
    "changelog_uri"     => "https://github.com/DataDog/datadog-api-client-ruby/blob/v3/packages/core/CHANGELOG.md",
    "documentation_uri" => "https://docs.datadoghq.com/api/",
    "source_code_uri"   => "https://github.com/DataDog/datadog-api-client-ruby/tree/v3/packages/core"
  }

  spec.add_runtime_dependency "httparty", "~> 0.20", ">= 0.20.0"

  spec.files         = Dir.glob("lib/**/*.rb", base: __dir__) + ["README.md"]
  spec.executables   = []
  spec.require_paths = ["lib"]
end
