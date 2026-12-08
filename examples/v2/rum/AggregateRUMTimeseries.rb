# Aggregate RUM session timeseries returns "Successful response" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
end
api_instance = DatadogAPIClient::V2::RUMAPI.new
p api_instance.aggregate_rum_timeseries("2e3e5d49-2833-4fdf-944d-dc73cd6676c8", "134f6c05-7da5-42bf-93d6-5f8f17166b21", RUMTimeseriesName::CPU, 1785924000000, 1785924001000, [
  RUMTimeseriesAggregation::MIN,
  RUMTimeseriesAggregation::MAX,
])
