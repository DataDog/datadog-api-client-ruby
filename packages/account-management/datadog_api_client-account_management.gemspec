# -*- encoding: utf-8 -*-

require_relative "lib/datadog_api_client/account_management/version"

Gem::Specification.new do |spec|
  spec.name        = "datadog_api_client-account_management"
  spec.version     = DatadogAPIClient::AccountManagement::VERSION
  spec.platform    = Gem::Platform::RUBY
  spec.authors     = ["Datadog, Inc."]
  spec.email       = ["support@datadoghq.com"]
  spec.homepage    = "https://github.com/DataDog/datadog-api-client-ruby"
  spec.summary     = "Datadog API client for Account Management"
  spec.description = "Users, roles, service accounts, API and application keys, SAML and login settings, authorized clients, access restrictions, data access controls and organization settings."
  spec.license     = "Apache-2.0"
  spec.required_ruby_version = ">= 2.5"

  spec.metadata = {
    "homepage_uri"      => "https://datadoghq.com/",
    "bug_tracker_uri"   => "https://github.com/DataDog/datadog-api-client-ruby/issues",
    "changelog_uri"     => "https://github.com/DataDog/datadog-api-client-ruby/blob/v3/packages/account-management/CHANGELOG.md",
    "documentation_uri" => "https://docs.datadoghq.com/api/",
    "source_code_uri"   => "https://github.com/DataDog/datadog-api-client-ruby/tree/v3/packages/account-management"
  }

  spec.add_runtime_dependency "datadog_api_client-core", "~> 0.0"

  spec.add_runtime_dependency "zeitwerk", "~> 2.6", ">= 2.6.0"

  spec.files         = Dir.glob("lib/**/*.rb", base: __dir__) + ["README.md"]
  spec.executables   = []
  spec.require_paths = ["lib"]
end
