# List metric SQL model property values returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
end
api_instance = DatadogAPIClient::V2::ExperimentsAPI.new
p api_instance.list_metric_sql_model_property_values("550e8400-e29b-41d4-a716-446655440020", "550e8400-e29b-41d4-a716-446655440023")
