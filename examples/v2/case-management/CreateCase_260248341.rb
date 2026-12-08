# Create a case with insights returns "CREATED" response

require "datadog_api_client"
DatadogAPIClient.configure do |config|
  config.access_token = ENV["DD_BEARER_TOKEN"]
end
api_instance = DatadogAPIClient::V2::CaseManagementAPI.new

body = DatadogAPIClient::V2::CaseCreateRequest.new({
  data: DatadogAPIClient::V2::CaseCreate.new({
    attributes: DatadogAPIClient::V2::CaseCreateAttributes.new({
      priority: DatadogAPIClient::V2::CasePriority::NOT_DEFINED,
      title: "Case with insights in 0cfbc5cbc676ee71",
      type_id: "00000000-0000-0000-0000-000000000001",
      insights: [
        DatadogAPIClient::V2::CaseInsight.new({
          type: DatadogAPIClient::V2::CaseInsightType::SECURITY_SIGNAL,
          ref: "/security/signals?event=AQAAAYvzExampleSignalId",
          resource_id: "AQAAAYvzExampleSignalId",
        }),
        DatadogAPIClient::V2::CaseInsight.new({
          type: DatadogAPIClient::V2::CaseInsightType::ERROR_TRACKING,
          ref: "/error-tracking/issue/2841440d-e780-4fe2-96cd-6a8c1d194da5",
          resource_id: "2841440d-e780-4fe2-96cd-6a8c1d194da5",
        }),
      ],
    }),
    relationships: DatadogAPIClient::V2::CaseCreateRelationships.new({
      project: DatadogAPIClient::V2::ProjectRelationship.new({
        data: DatadogAPIClient::V2::ProjectRelationshipData.new({
          id: "d4bbe1af-f36e-42f1-87c1-493ca35c320e",
          type: DatadogAPIClient::V2::ProjectResourceType::PROJECT,
        }),
      }),
    }),
    type: DatadogAPIClient::V2::CaseResourceType::CASE,
  }),
})
p api_instance.create_case(body)
