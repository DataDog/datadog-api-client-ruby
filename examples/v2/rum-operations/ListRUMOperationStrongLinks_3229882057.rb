# List RUM operation links returns "OK" response with pagination

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
end
api_instance = DatadogAPIClient::V2::RUMOperationsAPI.new

# there is a valid "rum_operation" in the system
RUM_OPERATION_DATA_ID = ENV["RUM_OPERATION_DATA_ID"]
opts = {
  operation_id: RUM_OPERATION_DATA_ID,
  page_limit: 1,
}
api_instance.list_rum_operation_strong_links_with_pagination(opts) { |item| puts item }
