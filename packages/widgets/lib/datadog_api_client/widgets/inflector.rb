require 'zeitwerk'

module DatadogAPIClient::Widgets
  class WidgetsInflector < Zeitwerk::Inflector
    def camelize(basename, abspath)
      model_name = "#{abspath.match(%r{datadog_api_client/widgets/(v[0-9])/})&.captures&.first}.#{basename}"
      overrides[model_name] || basename.split('_').each(&:capitalize!).join
    end

    def overrides
      @overrides ||= {
        # Models
          "v2.api_error_response" => "APIErrorResponse",
          "v2.create_or_update_widget_request" => "CreateOrUpdateWidgetRequest",
          "v2.create_or_update_widget_request_attributes" => "CreateOrUpdateWidgetRequestAttributes",
          "v2.create_or_update_widget_request_data" => "CreateOrUpdateWidgetRequestData",
          "v2.jsonapi_error_item" => "JSONAPIErrorItem",
          "v2.jsonapi_error_item_source" => "JSONAPIErrorItemSource",
          "v2.jsonapi_error_response" => "JSONAPIErrorResponse",
          "v2.widget_attributes" => "WidgetAttributes",
          "v2.widget_data" => "WidgetData",
          "v2.widget_definition" => "WidgetDefinition",
          "v2.widget_experience_type" => "WidgetExperienceType",
          "v2.widget_included_user" => "WidgetIncludedUser",
          "v2.widget_included_user_attributes" => "WidgetIncludedUserAttributes",
          "v2.widget_list_response" => "WidgetListResponse",
          "v2.widget_relationship_data" => "WidgetRelationshipData",
          "v2.widget_relationship_item" => "WidgetRelationshipItem",
          "v2.widget_relationships" => "WidgetRelationships",
          "v2.widget_response" => "WidgetResponse",
          "v2.widget_search_meta" => "WidgetSearchMeta",
          "v2.widget_type" => "WidgetType",
        # APIs
        "v2.widgets_api" => "WidgetsAPI"
        }
    end
  end
end