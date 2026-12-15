# frozen_string_literal: true

source 'https://rubygems.org'

Dir.glob(File.join(__dir__, 'packages', '*', '*.gemspec')).sort.each do |gemspec|
  gem File.basename(gemspec, '.gemspec'), path: File.dirname(gemspec)
end

group :development, :test do
  gem 'activesupport'
  gem 'bigdecimal', '= 3.1.9'
  gem 'cucumber', '~> 9.2.1'
  gem 'datadog-ci', '~> 1.11'
  gem 'json', '< 3.0.0'
  gem 'libddwaf', '= 1.18.0.0.1'
  gem 'gem-release'
  gem 'rake', '~> 13.0.1'
  gem 'ostruct'
  gem 'rspec-expectations'
  gem 'rubocop'
  gem 'rufo'
  gem 'simplecov', '< 1.0.0'
  gem 'timecop'
  gem 'vcr'
  gem 'webmock'
  gem 'zstandard'
  gem 'pry'
  gem 'i18n', '~> 1.14.0'
end

group :docs do
  gem 'github-markup'
  gem 'redcarpet'
  gem 'yard'
end
