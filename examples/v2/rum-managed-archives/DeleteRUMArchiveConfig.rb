# Delete an archive configuration returns "No Content" response

require "datadog_api_client"
api_instance = DatadogAPIClient::V2::RUMManagedArchivesAPI.new
api_instance.delete_rum_archive_config("15941ba1-e256-4701-9443-96c824b13e88")
