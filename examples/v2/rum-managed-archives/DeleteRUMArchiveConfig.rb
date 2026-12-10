# Delete an archive configuration returns "No Content" response

require "datadog_api_client"
api_instance = DatadogAPIClient::V2::RUMManagedArchivesAPI.new
api_instance.delete_rum_archive_config("9b1deb4d-3b7d-4bad-9bdd-2b0d7b3dcb6d")
