require 'zeitwerk'

module DatadogAPIClient::ReferenceTables
  class ReferenceTablesInflector < Zeitwerk::Inflector
    def camelize(basename, abspath)
      model_name = "#{abspath.match(%r{datadog_api_client/reference_tables/(v[0-9])/})&.captures&.first}.#{basename}"
      overrides[model_name] || basename.split('_').each(&:capitalize!).join
    end

    def overrides
      @overrides ||= {
        # Models
          "v2.api_error_response" => "APIErrorResponse",
          "v2.batch_delete_rows_request_array" => "BatchDeleteRowsRequestArray",
          "v2.batch_rows_query_data_type" => "BatchRowsQueryDataType",
          "v2.batch_rows_query_request" => "BatchRowsQueryRequest",
          "v2.batch_rows_query_request_data" => "BatchRowsQueryRequestData",
          "v2.batch_rows_query_request_data_attributes" => "BatchRowsQueryRequestDataAttributes",
          "v2.batch_rows_query_response" => "BatchRowsQueryResponse",
          "v2.batch_rows_query_response_data" => "BatchRowsQueryResponseData",
          "v2.batch_rows_query_response_data_relationships" => "BatchRowsQueryResponseDataRelationships",
          "v2.batch_rows_query_response_data_relationships_rows" => "BatchRowsQueryResponseDataRelationshipsRows",
          "v2.batch_upsert_rows_request_array" => "BatchUpsertRowsRequestArray",
          "v2.batch_upsert_rows_request_data" => "BatchUpsertRowsRequestData",
          "v2.batch_upsert_rows_request_data_attributes" => "BatchUpsertRowsRequestDataAttributes",
          "v2.batch_upsert_rows_request_data_attributes_value" => "BatchUpsertRowsRequestDataAttributesValue",
          "v2.create_table_request" => "CreateTableRequest",
          "v2.create_table_request_data" => "CreateTableRequestData",
          "v2.create_table_request_data_attributes" => "CreateTableRequestDataAttributes",
          "v2.create_table_request_data_attributes_file_metadata" => "CreateTableRequestDataAttributesFileMetadata",
          "v2.create_table_request_data_attributes_file_metadata_cloud_storage" => "CreateTableRequestDataAttributesFileMetadataCloudStorage",
          "v2.create_table_request_data_attributes_file_metadata_local_file" => "CreateTableRequestDataAttributesFileMetadataLocalFile",
          "v2.create_table_request_data_attributes_file_metadata_one_of_access_details" => "CreateTableRequestDataAttributesFileMetadataOneOfAccessDetails",
          "v2.create_table_request_data_attributes_file_metadata_one_of_access_details_aws_detail" => "CreateTableRequestDataAttributesFileMetadataOneOfAccessDetailsAwsDetail",
          "v2.create_table_request_data_attributes_file_metadata_one_of_access_details_azure_detail" => "CreateTableRequestDataAttributesFileMetadataOneOfAccessDetailsAzureDetail",
          "v2.create_table_request_data_attributes_file_metadata_one_of_access_details_gcp_detail" => "CreateTableRequestDataAttributesFileMetadataOneOfAccessDetailsGcpDetail",
          "v2.create_table_request_data_attributes_schema" => "CreateTableRequestDataAttributesSchema",
          "v2.create_table_request_data_attributes_schema_fields_items" => "CreateTableRequestDataAttributesSchemaFieldsItems",
          "v2.create_table_request_data_type" => "CreateTableRequestDataType",
          "v2.create_upload_request" => "CreateUploadRequest",
          "v2.create_upload_request_data" => "CreateUploadRequestData",
          "v2.create_upload_request_data_attributes" => "CreateUploadRequestDataAttributes",
          "v2.create_upload_request_data_type" => "CreateUploadRequestDataType",
          "v2.create_upload_response" => "CreateUploadResponse",
          "v2.create_upload_response_data" => "CreateUploadResponseData",
          "v2.create_upload_response_data_attributes" => "CreateUploadResponseDataAttributes",
          "v2.create_upload_response_data_type" => "CreateUploadResponseDataType",
          "v2.list_rows_response" => "ListRowsResponse",
          "v2.list_rows_response_links" => "ListRowsResponseLinks",
          "v2.list_rows_response_meta" => "ListRowsResponseMeta",
          "v2.list_rows_response_meta_page" => "ListRowsResponseMetaPage",
          "v2.patch_table_request" => "PatchTableRequest",
          "v2.patch_table_request_data" => "PatchTableRequestData",
          "v2.patch_table_request_data_attributes" => "PatchTableRequestDataAttributes",
          "v2.patch_table_request_data_attributes_file_metadata" => "PatchTableRequestDataAttributesFileMetadata",
          "v2.patch_table_request_data_attributes_file_metadata_cloud_storage" => "PatchTableRequestDataAttributesFileMetadataCloudStorage",
          "v2.patch_table_request_data_attributes_file_metadata_local_file" => "PatchTableRequestDataAttributesFileMetadataLocalFile",
          "v2.patch_table_request_data_attributes_file_metadata_one_of_access_details" => "PatchTableRequestDataAttributesFileMetadataOneOfAccessDetails",
          "v2.patch_table_request_data_attributes_file_metadata_one_of_access_details_aws_detail" => "PatchTableRequestDataAttributesFileMetadataOneOfAccessDetailsAwsDetail",
          "v2.patch_table_request_data_attributes_file_metadata_one_of_access_details_azure_detail" => "PatchTableRequestDataAttributesFileMetadataOneOfAccessDetailsAzureDetail",
          "v2.patch_table_request_data_attributes_file_metadata_one_of_access_details_gcp_detail" => "PatchTableRequestDataAttributesFileMetadataOneOfAccessDetailsGcpDetail",
          "v2.patch_table_request_data_attributes_schema" => "PatchTableRequestDataAttributesSchema",
          "v2.patch_table_request_data_attributes_schema_fields_items" => "PatchTableRequestDataAttributesSchemaFieldsItems",
          "v2.patch_table_request_data_type" => "PatchTableRequestDataType",
          "v2.reference_table_create_source_type" => "ReferenceTableCreateSourceType",
          "v2.reference_table_schema_field_type" => "ReferenceTableSchemaFieldType",
          "v2.reference_table_sort_type" => "ReferenceTableSortType",
          "v2.reference_table_source_type" => "ReferenceTableSourceType",
          "v2.table_result_v2" => "TableResultV2",
          "v2.table_result_v2_array" => "TableResultV2Array",
          "v2.table_result_v2_data" => "TableResultV2Data",
          "v2.table_result_v2_data_attributes" => "TableResultV2DataAttributes",
          "v2.table_result_v2_data_attributes_file_metadata" => "TableResultV2DataAttributesFileMetadata",
          "v2.table_result_v2_data_attributes_file_metadata_cloud_storage_error_type" => "TableResultV2DataAttributesFileMetadataCloudStorageErrorType",
          "v2.table_result_v2_data_attributes_file_metadata_one_of_access_details" => "TableResultV2DataAttributesFileMetadataOneOfAccessDetails",
          "v2.table_result_v2_data_attributes_file_metadata_one_of_access_details_aws_detail" => "TableResultV2DataAttributesFileMetadataOneOfAccessDetailsAwsDetail",
          "v2.table_result_v2_data_attributes_file_metadata_one_of_access_details_azure_detail" => "TableResultV2DataAttributesFileMetadataOneOfAccessDetailsAzureDetail",
          "v2.table_result_v2_data_attributes_file_metadata_one_of_access_details_gcp_detail" => "TableResultV2DataAttributesFileMetadataOneOfAccessDetailsGcpDetail",
          "v2.table_result_v2_data_attributes_schema" => "TableResultV2DataAttributesSchema",
          "v2.table_result_v2_data_attributes_schema_fields_items" => "TableResultV2DataAttributesSchemaFieldsItems",
          "v2.table_result_v2_data_type" => "TableResultV2DataType",
          "v2.table_row_resource_array" => "TableRowResourceArray",
          "v2.table_row_resource_array_meta" => "TableRowResourceArrayMeta",
          "v2.table_row_resource_data" => "TableRowResourceData",
          "v2.table_row_resource_data_attributes" => "TableRowResourceDataAttributes",
          "v2.table_row_resource_data_type" => "TableRowResourceDataType",
          "v2.table_row_resource_identifier" => "TableRowResourceIdentifier",
        # APIs
        "v2.reference_tables_api" => "ReferenceTablesAPI"
        }
    end
  end
end