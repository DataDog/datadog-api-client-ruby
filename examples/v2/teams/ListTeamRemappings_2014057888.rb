# List team remappings returns "OK" response with pagination

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.list_team_remappings".to_sym] = true
end
api_instance = DatadogAPIClient::V2::TeamsAPI.new
api_instance.list_team_remappings_with_pagination() { |item| puts item }
