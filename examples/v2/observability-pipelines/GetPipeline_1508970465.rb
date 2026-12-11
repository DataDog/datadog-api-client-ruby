# Get a pipeline preserves opaque UI metadata

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
end
api_instance = DatadogAPIClient::V2::ObservabilityPipelinesAPI.new

# there is a valid "pipeline_with_ui_metadata" in the system
PIPELINE_WITH_UI_METADATA_DATA_ID = ENV["PIPELINE_WITH_UI_METADATA_DATA_ID"]
p api_instance.get_pipeline(PIPELINE_WITH_UI_METADATA_DATA_ID)
