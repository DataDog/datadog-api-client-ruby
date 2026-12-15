require 'zeitwerk'

module DatadogAPIClient::DeliveryPerformance
  class DeliveryPerformanceInflector < Zeitwerk::Inflector
    def camelize(basename, abspath)
      model_name = "#{abspath.match(%r{datadog_api_client/delivery_performance/(v[0-9])/})&.captures&.first}.#{basename}"
      overrides[model_name] || basename.split('_').each(&:capitalize!).join
    end

    def overrides
      @overrides ||= {
        # Models
          "v2.ai_impact_user_activity_attributes" => "AIImpactUserActivityAttributes",
          "v2.ai_impact_user_activity_data" => "AIImpactUserActivityData",
          "v2.ai_impact_user_activity_request" => "AIImpactUserActivityRequest",
          "v2.ai_impact_user_activity_type" => "AIImpactUserActivityType",
          "v2.api_error_response" => "APIErrorResponse",
          "v2.dora_deployment_fetch_response" => "DORADeploymentFetchResponse",
          "v2.dora_deployment_object" => "DORADeploymentObject",
          "v2.dora_deployment_object_attributes" => "DORADeploymentObjectAttributes",
          "v2.dora_deployment_patch_by_version_remediation" => "DORADeploymentPatchByVersionRemediation",
          "v2.dora_deployment_patch_by_version_remediation_by_id" => "DORADeploymentPatchByVersionRemediationByID",
          "v2.dora_deployment_patch_by_version_remediation_by_version" => "DORADeploymentPatchByVersionRemediationByVersion",
          "v2.dora_deployment_patch_by_version_request" => "DORADeploymentPatchByVersionRequest",
          "v2.dora_deployment_patch_by_version_request_attributes" => "DORADeploymentPatchByVersionRequestAttributes",
          "v2.dora_deployment_patch_by_version_request_data" => "DORADeploymentPatchByVersionRequestData",
          "v2.dora_deployment_patch_remediation" => "DORADeploymentPatchRemediation",
          "v2.dora_deployment_patch_remediation_type" => "DORADeploymentPatchRemediationType",
          "v2.dora_deployment_patch_request" => "DORADeploymentPatchRequest",
          "v2.dora_deployment_patch_request_attributes" => "DORADeploymentPatchRequestAttributes",
          "v2.dora_deployment_patch_request_data" => "DORADeploymentPatchRequestData",
          "v2.dora_deployment_patch_request_data_type" => "DORADeploymentPatchRequestDataType",
          "v2.dora_deployment_request" => "DORADeploymentRequest",
          "v2.dora_deployment_request_attributes" => "DORADeploymentRequestAttributes",
          "v2.dora_deployment_request_data" => "DORADeploymentRequestData",
          "v2.dora_deployment_response" => "DORADeploymentResponse",
          "v2.dora_deployment_response_data" => "DORADeploymentResponseData",
          "v2.dora_deployments_list_response" => "DORADeploymentsListResponse",
          "v2.dora_deployment_type" => "DORADeploymentType",
          "v2.dora_failure_fetch_response" => "DORAFailureFetchResponse",
          "v2.dora_failure_request" => "DORAFailureRequest",
          "v2.dora_failure_request_attributes" => "DORAFailureRequestAttributes",
          "v2.dora_failure_request_data" => "DORAFailureRequestData",
          "v2.dora_failure_response" => "DORAFailureResponse",
          "v2.dora_failure_response_data" => "DORAFailureResponseData",
          "v2.dora_failures_list_response" => "DORAFailuresListResponse",
          "v2.dora_failure_type" => "DORAFailureType",
          "v2.dora_git_info" => "DORAGitInfo",
          "v2.dora_git_info_response" => "DORAGitInfoResponse",
          "v2.dora_incident_object" => "DORAIncidentObject",
          "v2.dora_incident_object_attributes" => "DORAIncidentObjectAttributes",
          "v2.dora_list_deployments_request" => "DORAListDeploymentsRequest",
          "v2.dora_list_deployments_request_attributes" => "DORAListDeploymentsRequestAttributes",
          "v2.dora_list_deployments_request_data" => "DORAListDeploymentsRequestData",
          "v2.dora_list_deployments_request_data_type" => "DORAListDeploymentsRequestDataType",
          "v2.dora_list_failures_request" => "DORAListFailuresRequest",
          "v2.dora_list_failures_request_attributes" => "DORAListFailuresRequestAttributes",
          "v2.dora_list_failures_request_data" => "DORAListFailuresRequestData",
          "v2.dora_list_failures_request_data_type" => "DORAListFailuresRequestDataType",
          "v2.jsonapi_error_item" => "JSONAPIErrorItem",
          "v2.jsonapi_error_item_source" => "JSONAPIErrorItemSource",
          "v2.jsonapi_error_response" => "JSONAPIErrorResponse",
        # APIs
        "v2.delivery_performance_api" => "DeliveryPerformanceAPI"
        }
    end
  end
end