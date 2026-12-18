# Search RUM operations returns "OK" response with pagination

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
end
api_instance = DatadogAPIClient::V2::RUMOperationsAPI.new
opts = {
  query: "examplerumoperation",
  page_limit: 1,
}
api_instance.list_rum_operations_with_pagination(opts) { |item| puts item }
