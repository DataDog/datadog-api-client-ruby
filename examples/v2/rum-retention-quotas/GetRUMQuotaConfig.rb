# Get a RUM retention quota configuration returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
end
api_instance = DatadogAPIClient::V2::RUMRetentionQuotasAPI.new
p api_instance.get_rum_quota_config(RUMRetentionQuotaScopeType::APPLICATION, "15941ba1-e256-4701-9443-96c824b13e88")
