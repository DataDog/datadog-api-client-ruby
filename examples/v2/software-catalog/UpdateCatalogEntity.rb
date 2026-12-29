# Patch an entity returns "ACCEPTED" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
end
api_instance = DatadogAPIClient::V2::SoftwareCatalogAPI.new

# there is a valid "entity" in the system
ENTITY_DATA_0_ATTRIBUTES_NAME = ENV["ENTITY_DATA_0_ATTRIBUTES_NAME"]

body = DatadogAPIClient::V2::UpdateCatalogEntityRequest.new({
  api_version: "v3",
  kind: "service",
  metadata: DatadogAPIClient::V2::UpdateCatalogEntityRequestMetadata.new({
    name: ENTITY_DATA_0_ATTRIBUTES_NAME,
  }),
})
p api_instance.update_catalog_entity(body)
