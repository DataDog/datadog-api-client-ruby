# Get all permanent RUM retention filters returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
end
api_instance = DatadogAPIClient::V2::RUMRetentionFiltersAPI.new
p api_instance.list_permanent_retention_filters("15941ba1-e256-4701-9443-96c824b13e88")
