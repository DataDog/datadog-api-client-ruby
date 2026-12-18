# Delete a RUM retention quota configuration returns "No Content" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
end
api_instance = DatadogAPIClient::V2::RUMRetentionQuotasAPI.new
api_instance.delete_rum_quota_config(RUMRetentionQuotaScopeType::APPLICATION, "15941ba1-e256-4701-9443-96c824b13e88")
