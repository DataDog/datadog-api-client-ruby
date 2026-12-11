require 'zeitwerk'

module DatadogAPIClient::HostMonitoring
  class HostMonitoringInflector < Zeitwerk::Inflector
    def camelize(basename, abspath)
      model_name = "#{abspath.match(%r{datadog_api_client/host_monitoring/(v[0-9])/})&.captures&.first}.#{basename}"
      overrides[model_name] || basename.split('_').each(&:capitalize!).join
    end

    def overrides
      @overrides ||= {
        # Models
          "v1.api_error_response" => "APIErrorResponse",
          "v1.host" => "Host",
          "v1.host_list_response" => "HostListResponse",
          "v1.host_meta" => "HostMeta",
          "v1.host_meta_install_method" => "HostMetaInstallMethod",
          "v1.host_metrics" => "HostMetrics",
          "v1.host_mute_response" => "HostMuteResponse",
          "v1.host_mute_settings" => "HostMuteSettings",
          "v1.host_tags" => "HostTags",
          "v1.host_totals" => "HostTotals",
          "v1.jsonapi_error_item" => "JSONAPIErrorItem",
          "v1.jsonapi_error_item_source" => "JSONAPIErrorItemSource",
          "v1.jsonapi_error_response" => "JSONAPIErrorResponse",
          "v1.tag_to_hosts" => "TagToHosts",
          "v2.api_error_response" => "APIErrorResponse",
          "v2.jsonapi_error_item" => "JSONAPIErrorItem",
          "v2.jsonapi_error_item_source" => "JSONAPIErrorItemSource",
          "v2.jsonapi_error_response" => "JSONAPIErrorResponse",
          "v2.process_summaries_meta" => "ProcessSummariesMeta",
          "v2.process_summaries_meta_page" => "ProcessSummariesMetaPage",
          "v2.process_summaries_response" => "ProcessSummariesResponse",
          "v2.process_summary" => "ProcessSummary",
          "v2.process_summary_attributes" => "ProcessSummaryAttributes",
          "v2.process_summary_type" => "ProcessSummaryType",
        # APIs
        "v1.hosts_api" => "HostsAPI",
        "v1.tags_api" => "TagsAPI",
        "v2.processes_api" => "ProcessesAPI"
        }
    end
  end
end