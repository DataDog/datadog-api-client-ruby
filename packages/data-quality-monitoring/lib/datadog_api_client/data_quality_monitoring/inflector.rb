require 'zeitwerk'

module DatadogAPIClient::DataQualityMonitoring
  class DataQualityMonitoringInflector < Zeitwerk::Inflector
    def camelize(basename, abspath)
      model_name = "#{abspath.match(%r{datadog_api_client/data_quality_monitoring/(v[0-9])/})&.captures&.first}.#{basename}"
      overrides[model_name] || basename.split('_').each(&:capitalize!).join
    end

    def overrides
      @overrides ||= {
        # Models
          "v2.api_error_response" => "APIErrorResponse",
          "v2.data_observability_monitor_run_status" => "DataObservabilityMonitorRunStatus",
          "v2.data_observability_monitor_run_type" => "DataObservabilityMonitorRunType",
          "v2.get_data_observability_monitor_run_status_response" => "GetDataObservabilityMonitorRunStatusResponse",
          "v2.get_data_observability_monitor_run_status_response_attributes" => "GetDataObservabilityMonitorRunStatusResponseAttributes",
          "v2.get_data_observability_monitor_run_status_response_data" => "GetDataObservabilityMonitorRunStatusResponseData",
          "v2.jsonapi_error_item" => "JSONAPIErrorItem",
          "v2.jsonapi_error_item_source" => "JSONAPIErrorItemSource",
          "v2.jsonapi_error_response" => "JSONAPIErrorResponse",
          "v2.run_data_observability_monitor_response" => "RunDataObservabilityMonitorResponse",
          "v2.run_data_observability_monitor_response_data" => "RunDataObservabilityMonitorResponseData",
        # APIs
        "v2.data_observability_api" => "DataObservabilityAPI"
        }
    end
  end
end