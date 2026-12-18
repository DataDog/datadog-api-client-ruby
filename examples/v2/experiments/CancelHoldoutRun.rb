# Cancel holdout run returns "The analysis run was canceled." response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
end
api_instance = DatadogAPIClient::V2::ExperimentsAPI.new
api_instance.cancel_holdout_run("f1f2f3f4-0000-0000-0000-000000000000")
