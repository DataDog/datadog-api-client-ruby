# Get periodic cluster autoscaling recommendations decodes a populated response filtered by cluster ID

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.get_cluster_autoscaling_periodic_recommendations".to_sym] = true
end
api_instance = DatadogAPIClient::V2::OrchestrationAPI.new
opts = {
  filter_cluster_id: "6f1e3b63-10cc-4ca6-9d64-cf73f65ed54f",
}
p api_instance.get_cluster_autoscaling_periodic_recommendations("sdk-test-cluster", opts)
