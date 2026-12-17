# List RUM retention filter suggestions returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
end
api_instance = DatadogAPIClient::V2::RUMRetentionFiltersAPI.new
p api_instance.list_rum_retention_filter_suggestions("49651cb8-64f0-4673-abab-83a61caf5ab0")
