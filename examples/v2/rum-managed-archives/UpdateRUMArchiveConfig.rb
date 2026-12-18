# Create or update an archive configuration returns "OK" response

require "datadog_api_client"
api_instance = DatadogAPIClient::V2::RUMManagedArchivesAPI.new

body = DatadogAPIClient::V2::RUMArchiveConfigUpsertRequest.new({
  data: DatadogAPIClient::V2::RUMArchiveConfigUpsertData.new({
    attributes: DatadogAPIClient::V2::RUMArchiveConfigUpsertAttributes.new({
      enabled: true,
      retention_days: 90,
    }),
    id: "15941ba1-e256-4701-9443-96c824b13e88",
    type: DatadogAPIClient::V2::RUMArchiveConfigType::RUM_ARCHIVE_CONFIG,
  }),
})
p api_instance.update_rum_archive_config("15941ba1-e256-4701-9443-96c824b13e88", body)
