# -*- encoding: utf-8 -*-

require_relative "lib/datadog_api_client/incident_response/version"

Gem::Specification.new do |spec|
  spec.name        = "datadog_api_client-incident_response"
  spec.version     = DatadogAPIClient::IncidentResponse::VERSION
  spec.platform    = Gem::Platform::RUBY
  spec.authors     = ["Datadog, Inc."]
  spec.email       = ["support@datadoghq.com"]
  spec.homepage    = "https://github.com/DataDog/datadog-api-client-ruby"
  spec.summary     = "Datadog API client for Incident Response"
  spec.description = "Incidents and their configuration, On-Call schedules, escalation policies, routing rules and paging."
  spec.license     = "Apache-2.0"
  spec.required_ruby_version = ">= 2.5"

  spec.metadata = {
    "homepage_uri"      => "https://datadoghq.com/",
    "bug_tracker_uri"   => "https://github.com/DataDog/datadog-api-client-ruby/issues",
    "changelog_uri"     => "https://github.com/DataDog/datadog-api-client-ruby/blob/v3/packages/incident-response/CHANGELOG.md",
    "documentation_uri" => "https://docs.datadoghq.com/api/",
    "source_code_uri"   => "https://github.com/DataDog/datadog-api-client-ruby/tree/v3/packages/incident-response"
  }

  spec.add_runtime_dependency "datadog_api_client-core", "~> 0.0"

  spec.add_runtime_dependency "zeitwerk", "~> 2.6", ">= 2.6.0"

  spec.files         = Dir.glob("lib/**/*.rb", base: __dir__) + ["README.md"]
  spec.executables   = []
  spec.require_paths = ["lib"]
end
