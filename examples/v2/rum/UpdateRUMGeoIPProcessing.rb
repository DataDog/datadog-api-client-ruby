# Update GeoIP processing configuration returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
end
api_instance = DatadogAPIClient::V2::RUMAPI.new

body = DatadogAPIClient::V2::RUMGeoIPProcessingUpdateRequest.new({
  data: DatadogAPIClient::V2::RUMGeoIPProcessingUpdateData.new({
    attributes: DatadogAPIClient::V2::RUMGeoIPProcessingUpdateAttributes.new({
      remove_geo: false,
      remove_ip: true,
    }),
    id: "abcd1234-0000-0000-abcd-1234abcd5678",
    type: DatadogAPIClient::V2::RUMGeoIPProcessingType::RUM_GEOIP_PROCESSING,
  }),
})
p api_instance.update_rum_geo_ip_processing("9b1deb4d-3b7d-4bad-9bdd-2b0d7b3dcb6d", body)
