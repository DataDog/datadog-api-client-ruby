# Create postmortem attachment returns "Created" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
  config.unstable_operations["v2.create_incident_postmortem_attachment".to_sym] = true
end
api_instance = DatadogAPIClient::V2::IncidentsAPI.new

body = DatadogAPIClient::V2::PostmortemAttachmentRequest.new({
  data: DatadogAPIClient::V2::PostmortemAttachmentRequestData.new({
    type: DatadogAPIClient::V2::IncidentAttachmentType::INCIDENT_ATTACHMENTS,
    attributes: DatadogAPIClient::V2::PostmortemAttachmentRequestAttributes.new({
      postmortem_template_id: "93645509-874e-45c4-adfa-623bfeaead89-123",
      title: "Postmortem-IR-123",
      content: '# Incident Report - IR-123\n[...]',
      cells: [
        DatadogAPIClient::V2::PostmortemCell.new({
          type: DatadogAPIClient::V2::PostmortemCellType::NOTEBOOK_CELLS,
          attributes: DatadogAPIClient::V2::PostmortemCellAttributes.new({
            definition: DatadogAPIClient::V2::PostmortemCellDefinition.new({
              type: DatadogAPIClient::V2::PostmortemCellDefinitionType::MARKDOWN,
              text: '## Incident Summary\nThis incident was caused by...',
            }),
          }),
        }),
      ],
    }),
  }),
})
p api_instance.create_incident_postmortem_attachment("00000000-0000-0000-0000-000000000000", body)
