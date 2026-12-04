require 'zeitwerk'

module DatadogAPIClient::NetworkMonitoring
  class NetworkMonitoringInflector < Zeitwerk::Inflector
    def camelize(basename, abspath)
      model_name = "#{abspath.match(%r{datadog_api_client/network_monitoring/(v[0-9])/})&.captures&.first}.#{basename}"
      overrides[model_name] || basename.split('_').each(&:capitalize!).join
    end

    def overrides
      @overrides ||= {
        # Models
          "v2.api_error_response" => "APIErrorResponse",
          "v2.device_attributes" => "DeviceAttributes",
          "v2.device_attributes_interface_statuses" => "DeviceAttributesInterfaceStatuses",
          "v2.devices_list_data" => "DevicesListData",
          "v2.device_tags_by_source" => "DeviceTagsBySource",
          "v2.dns_metric_key" => "DnsMetricKey",
          "v2.get_device_attributes" => "GetDeviceAttributes",
          "v2.get_device_data" => "GetDeviceData",
          "v2.get_device_response" => "GetDeviceResponse",
          "v2.get_interfaces_data" => "GetInterfacesData",
          "v2.get_interfaces_response" => "GetInterfacesResponse",
          "v2.interface_attributes" => "InterfaceAttributes",
          "v2.interface_attributes_status" => "InterfaceAttributesStatus",
          "v2.jsonapi_error_item" => "JSONAPIErrorItem",
          "v2.jsonapi_error_item_source" => "JSONAPIErrorItemSource",
          "v2.jsonapi_error_response" => "JSONAPIErrorResponse",
          "v2.list_devices_response" => "ListDevicesResponse",
          "v2.list_devices_response_metadata" => "ListDevicesResponseMetadata",
          "v2.list_devices_response_metadata_page" => "ListDevicesResponseMetadataPage",
          "v2.list_interface_tags_response" => "ListInterfaceTagsResponse",
          "v2.list_interface_tags_response_data" => "ListInterfaceTagsResponseData",
          "v2.list_tags_response" => "ListTagsResponse",
          "v2.list_tags_response_data" => "ListTagsResponseData",
          "v2.list_tags_response_data_attributes" => "ListTagsResponseDataAttributes",
          "v2.single_aggregated_connection_response_array" => "SingleAggregatedConnectionResponseArray",
          "v2.single_aggregated_connection_response_data" => "SingleAggregatedConnectionResponseData",
          "v2.single_aggregated_connection_response_data_attributes" => "SingleAggregatedConnectionResponseDataAttributes",
          "v2.single_aggregated_connection_response_data_type" => "SingleAggregatedConnectionResponseDataType",
          "v2.single_aggregated_dns_response_array" => "SingleAggregatedDnsResponseArray",
          "v2.single_aggregated_dns_response_data" => "SingleAggregatedDnsResponseData",
          "v2.single_aggregated_dns_response_data_attributes" => "SingleAggregatedDnsResponseDataAttributes",
          "v2.single_aggregated_dns_response_data_attributes_group_by_items" => "SingleAggregatedDnsResponseDataAttributesGroupByItems",
          "v2.single_aggregated_dns_response_data_attributes_metrics_items" => "SingleAggregatedDnsResponseDataAttributesMetricsItems",
          "v2.single_aggregated_dns_response_data_type" => "SingleAggregatedDnsResponseDataType",
        # APIs
        "v2.cloud_network_monitoring_api" => "CloudNetworkMonitoringAPI",
        "v2.network_device_monitoring_api" => "NetworkDeviceMonitoringAPI"
        }
    end
  end
end