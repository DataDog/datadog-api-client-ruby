require 'zeitwerk'

module DatadogAPIClient::Ddsql
  class DdsqlInflector < Zeitwerk::Inflector
    def camelize(basename, abspath)
      model_name = "#{abspath.match(%r{datadog_api_client/ddsql/(v[0-9])/})&.captures&.first}.#{basename}"
      overrides[model_name] || basename.split('_').each(&:capitalize!).join
    end

    def overrides
      @overrides ||= {
        # Models
          "v2.api_error_response" => "APIErrorResponse",
          "v2.ddsql_tabular_query_column" => "DdsqlTabularQueryColumn",
          "v2.ddsql_tabular_query_fetch_request" => "DdsqlTabularQueryFetchRequest",
          "v2.ddsql_tabular_query_fetch_request_attributes" => "DdsqlTabularQueryFetchRequestAttributes",
          "v2.ddsql_tabular_query_fetch_request_data" => "DdsqlTabularQueryFetchRequestData",
          "v2.ddsql_tabular_query_fetch_request_type" => "DdsqlTabularQueryFetchRequestType",
          "v2.ddsql_tabular_query_request" => "DdsqlTabularQueryRequest",
          "v2.ddsql_tabular_query_request_attributes" => "DdsqlTabularQueryRequestAttributes",
          "v2.ddsql_tabular_query_request_data" => "DdsqlTabularQueryRequestData",
          "v2.ddsql_tabular_query_request_type" => "DdsqlTabularQueryRequestType",
          "v2.ddsql_tabular_query_response" => "DdsqlTabularQueryResponse",
          "v2.ddsql_tabular_query_response_attributes" => "DdsqlTabularQueryResponseAttributes",
          "v2.ddsql_tabular_query_response_data" => "DdsqlTabularQueryResponseData",
          "v2.ddsql_tabular_query_response_meta" => "DdsqlTabularQueryResponseMeta",
          "v2.ddsql_tabular_query_response_type" => "DdsqlTabularQueryResponseType",
          "v2.ddsql_tabular_query_state" => "DdsqlTabularQueryState",
          "v2.ddsql_tabular_query_time_window" => "DdsqlTabularQueryTimeWindow",
          "v2.jsonapi_error_item" => "JSONAPIErrorItem",
          "v2.jsonapi_error_item_source" => "JSONAPIErrorItemSource",
          "v2.jsonapi_error_response" => "JSONAPIErrorResponse",
        # APIs
        "v2.ddsql_api" => "DDSQLAPI"
        }
    end
  end
end