# Get an archive configuration returns "OK" response

require "datadog_api_client"
api_instance = DatadogAPIClient::V2::RUMManagedArchivesAPI.new
p api_instance.get_rum_archive_config("9b1deb4d-3b7d-4bad-9bdd-2b0d7b3dcb6d")
