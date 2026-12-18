# List archive configurations returns "OK" response with pagination

require "datadog_api_client"
api_instance = DatadogAPIClient::V2::RUMManagedArchivesAPI.new
opts = {
  page_size: 1,
}
api_instance.list_rum_archive_configs_with_pagination(opts) { |item| puts item }
