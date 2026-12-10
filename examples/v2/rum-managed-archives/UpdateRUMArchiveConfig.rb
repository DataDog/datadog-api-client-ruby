# Create or update an archive configuration returns "OK" response

require "datadog_api_client"
api_instance = DatadogAPIClient::V2::RUMManagedArchivesAPI.new

body = DatadogAPIClient::V2::RumArchiveConfigUpsertRequest.new({
  data: DatadogAPIClient::V2::RumArchiveConfigUpsertData.new({
    attributes: DatadogAPIClient::V2::RumArchiveConfigUpsertAttributes.new({
      enabled: true,
      retention_days: 90,
    }),
    id: "abcd1234-0000-0000-abcd-1234abcd5678",
    type: DatadogAPIClient::V2::RumArchiveConfigType::RUM_ARCHIVE_CONFIG,
  }),
})
p api_instance.update_rum_archive_config("9b1deb4d-3b7d-4bad-9bdd-2b0d7b3dcb6d", body)
