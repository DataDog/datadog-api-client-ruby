require 'zeitwerk'

module DatadogAPIClient::DeviceMonitoring
  class DeviceMonitoringInflector < Zeitwerk::Inflector
    def camelize(basename, abspath)
      model_name = "#{abspath.match(%r{datadog_api_client/device_monitoring/(v[0-9])/})&.captures&.first}.#{basename}"
      overrides[model_name] || basename.split('_').each(&:capitalize!).join
    end

    def overrides
      @overrides ||= {
        # Models
          "v2.api_error_response" => "APIErrorResponse",
          "v2.device_base_array" => "DeviceBaseArray",
          "v2.device_base_array_links" => "DeviceBaseArrayLinks",
          "v2.device_base_array_meta" => "DeviceBaseArrayMeta",
          "v2.device_base_array_meta_page" => "DeviceBaseArrayMetaPage",
          "v2.device_base_data" => "DeviceBaseData",
          "v2.device_base_data_attributes" => "DeviceBaseDataAttributes",
          "v2.device_details" => "DeviceDetails",
          "v2.device_details_data" => "DeviceDetailsData",
          "v2.device_details_data_attributes" => "DeviceDetailsDataAttributes",
          "v2.device_details_data_type" => "DeviceDetailsDataType",
          "v2.device_employee" => "DeviceEmployee",
          "v2.device_geo_ip" => "DeviceGeoIP",
          "v2.device_status" => "DeviceStatus",
          "v2.jsonapi_error_item" => "JSONAPIErrorItem",
          "v2.jsonapi_error_item_source" => "JSONAPIErrorItemSource",
          "v2.jsonapi_error_response" => "JSONAPIErrorResponse",
        # APIs
        "v2.end_user_device_monitoring_api" => "EndUserDeviceMonitoringAPI"
        }
    end
  end
end