# Update GeoIP processing configuration returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
end
api_instance = DatadogAPIClient::V2::RUMAPI.new

# there is a valid "rum_application" in the system
RUM_APPLICATION_DATA_ID = ENV["RUM_APPLICATION_DATA_ID"]

body = DatadogAPIClient::V2::RUMGeoIPProcessingUpdateRequest.new({
  data: DatadogAPIClient::V2::RUMGeoIPProcessingUpdateData.new({
    attributes: DatadogAPIClient::V2::RUMGeoIPProcessingUpdateAttributes.new({
      remove_geo: false,
      remove_ip: true,
    }),
    id: RUM_APPLICATION_DATA_ID,
    type: DatadogAPIClient::V2::RUMGeoIPProcessingType::RUM_GEOIP_PROCESSING,
  }),
})
p api_instance.update_rum_geo_ip_processing(RUM_APPLICATION_DATA_ID, body)
