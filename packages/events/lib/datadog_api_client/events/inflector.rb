require 'zeitwerk'

module DatadogAPIClient::Events
  class EventsInflector < Zeitwerk::Inflector
    def camelize(basename, abspath)
      model_name = "#{abspath.match(%r{datadog_api_client/events/(v[0-9])/})&.captures&.first}.#{basename}"
      overrides[model_name] || basename.split('_').each(&:capitalize!).join
    end

    def overrides
      @overrides ||= {
        # Models
          "v1.api_error_response" => "APIErrorResponse",
          "v1.event" => "Event",
          "v1.event_alert_type" => "EventAlertType",
          "v1.event_create_request" => "EventCreateRequest",
          "v1.event_create_response" => "EventCreateResponse",
          "v1.event_list_response" => "EventListResponse",
          "v1.event_priority" => "EventPriority",
          "v1.event_response" => "EventResponse",
          "v2.alert_event_attributes" => "AlertEventAttributes",
          "v2.alert_event_attributes_links_item" => "AlertEventAttributesLinksItem",
          "v2.alert_event_attributes_links_item_category" => "AlertEventAttributesLinksItemCategory",
          "v2.alert_event_attributes_priority" => "AlertEventAttributesPriority",
          "v2.alert_event_attributes_status" => "AlertEventAttributesStatus",
          "v2.alert_event_custom_attributes" => "AlertEventCustomAttributes",
          "v2.alert_event_custom_attributes_links_items" => "AlertEventCustomAttributesLinksItems",
          "v2.alert_event_custom_attributes_links_items_category" => "AlertEventCustomAttributesLinksItemsCategory",
          "v2.alert_event_custom_attributes_priority" => "AlertEventCustomAttributesPriority",
          "v2.alert_event_custom_attributes_status" => "AlertEventCustomAttributesStatus",
          "v2.api_error_response" => "APIErrorResponse",
          "v2.change_event_attributes" => "ChangeEventAttributes",
          "v2.change_event_attributes_author" => "ChangeEventAttributesAuthor",
          "v2.change_event_attributes_author_type" => "ChangeEventAttributesAuthorType",
          "v2.change_event_attributes_changed_resource" => "ChangeEventAttributesChangedResource",
          "v2.change_event_attributes_changed_resource_type" => "ChangeEventAttributesChangedResourceType",
          "v2.change_event_attributes_impacted_resources_item" => "ChangeEventAttributesImpactedResourcesItem",
          "v2.change_event_attributes_impacted_resources_item_type" => "ChangeEventAttributesImpactedResourcesItemType",
          "v2.change_event_custom_attributes" => "ChangeEventCustomAttributes",
          "v2.change_event_custom_attributes_author" => "ChangeEventCustomAttributesAuthor",
          "v2.change_event_custom_attributes_author_type" => "ChangeEventCustomAttributesAuthorType",
          "v2.change_event_custom_attributes_changed_resource" => "ChangeEventCustomAttributesChangedResource",
          "v2.change_event_custom_attributes_changed_resource_type" => "ChangeEventCustomAttributesChangedResourceType",
          "v2.change_event_custom_attributes_impacted_resources_items" => "ChangeEventCustomAttributesImpactedResourcesItems",
          "v2.change_event_custom_attributes_impacted_resources_items_type" => "ChangeEventCustomAttributesImpactedResourcesItemsType",
          "v2.event" => "Event",
          "v2.event_attributes" => "EventAttributes",
          "v2.event_category" => "EventCategory",
          "v2.event_create_request" => "EventCreateRequest",
          "v2.event_create_request_payload" => "EventCreateRequestPayload",
          "v2.event_create_request_type" => "EventCreateRequestType",
          "v2.event_create_response" => "EventCreateResponse",
          "v2.event_create_response_attributes" => "EventCreateResponseAttributes",
          "v2.event_create_response_attributes_attributes" => "EventCreateResponseAttributesAttributes",
          "v2.event_create_response_attributes_attributes_evt" => "EventCreateResponseAttributesAttributesEvt",
          "v2.event_create_response_payload" => "EventCreateResponsePayload",
          "v2.event_create_response_payload_links" => "EventCreateResponsePayloadLinks",
          "v2.event_payload" => "EventPayload",
          "v2.event_payload_attributes" => "EventPayloadAttributes",
          "v2.event_payload_integration_id" => "EventPayloadIntegrationId",
          "v2.event_priority" => "EventPriority",
          "v2.event_response" => "EventResponse",
          "v2.event_response_attributes" => "EventResponseAttributes",
          "v2.events_list_request" => "EventsListRequest",
          "v2.events_list_response" => "EventsListResponse",
          "v2.events_list_response_links" => "EventsListResponseLinks",
          "v2.events_query_filter" => "EventsQueryFilter",
          "v2.events_query_options" => "EventsQueryOptions",
          "v2.events_request_page" => "EventsRequestPage",
          "v2.events_response_metadata" => "EventsResponseMetadata",
          "v2.events_response_metadata_page" => "EventsResponseMetadataPage",
          "v2.events_sort" => "EventsSort",
          "v2.event_status_type" => "EventStatusType",
          "v2.events_warning" => "EventsWarning",
          "v2.event_system_attributes" => "EventSystemAttributes",
          "v2.event_system_attributes_category" => "EventSystemAttributesCategory",
          "v2.event_system_attributes_integration_id" => "EventSystemAttributesIntegrationId",
          "v2.event_type" => "EventType",
          "v2.jsonapi_error_item" => "JSONAPIErrorItem",
          "v2.jsonapi_error_item_source" => "JSONAPIErrorItemSource",
          "v2.jsonapi_error_response" => "JSONAPIErrorResponse",
          "v2.monitor_type" => "MonitorType",
          "v2.v2_event" => "V2Event",
          "v2.v2_event_attributes" => "V2EventAttributes",
          "v2.v2_event_attributes_attributes" => "V2EventAttributesAttributes",
          "v2.v2_event_response" => "V2EventResponse",
        # APIs
        "v1.events_api" => "EventsAPI",
        "v2.events_api" => "EventsAPI"
        }
    end
  end
end