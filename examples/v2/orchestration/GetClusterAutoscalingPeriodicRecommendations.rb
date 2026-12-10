# Get periodic cluster autoscaling recommendations returns "The latest recommendations, or an empty data array for a
# cluster that is not visible." response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.get_cluster_autoscaling_periodic_recommendations".to_sym] = true
end
api_instance = DatadogAPIClient::V2::OrchestrationAPI.new
p api_instance.get_cluster_autoscaling_periodic_recommendations("cascl-sdk-missing-exampleorchestration")
