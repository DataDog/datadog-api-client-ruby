# Delete a RUM retention filter returns "No Content" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
end
api_instance = DatadogAPIClient::V2::RUMRetentionFiltersAPI.new

# there is a valid "rum_retention_filter" in the system
RUM_RETENTION_FILTER_DATA_ID = ENV["RUM_RETENTION_FILTER_DATA_ID"]
api_instance.delete_retention_filter("15941ba1-e256-4701-9443-96c824b13e88", RUM_RETENTION_FILTER_DATA_ID)
