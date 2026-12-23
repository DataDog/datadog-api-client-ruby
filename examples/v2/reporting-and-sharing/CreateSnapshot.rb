# Create a graph snapshot returns "OK" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.create_snapshot".to_sym] = true
end
api_instance = DatadogAPIClient::V2::ReportingAndSharingAPI.new

body = DatadogAPIClient::V2::CreateSnapshotRequest.new({
  data: DatadogAPIClient::V2::CreateSnapshotDataRequest.new({
    type: DatadogAPIClient::V2::CreateSnapshotType::CREATE_SNAPSHOT,
    attributes: DatadogAPIClient::V2::CreateSnapshotDataAttributesRequest.new({
      widget_definition: {
        "type": "timeseries", "requests": "[{'q': 'avg:system.cpu.user{*}'}]",
      },
      start: 1692464000000,
      _end: 1692464800000,
      is_authenticated: false,
      ttl: DatadogAPIClient::V2::CreateSnapshotTTL::SIXTY_DAYS,
      height: 185,
      width: 300,
      additional_config: DatadogAPIClient::V2::CreateSnapshotAdditionalConfig.new({
        template_variables: [
          DatadogAPIClient::V2::CreateSnapshotTemplateVariable.new({
            name: "host",
            prefix: "host",
            values: [
              "web-server-1",
              "web-server-2",
            ],
          }),
        ],
        timeseries_legend_type: DatadogAPIClient::V2::CreateSnapshotTimeseriesLegendType::EXPANDED,
        timezone_offset_minutes: 300,
      }),
    }),
  }),
})
p api_instance.create_snapshot(body)
