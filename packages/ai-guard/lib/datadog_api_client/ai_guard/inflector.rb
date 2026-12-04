require 'zeitwerk'

module DatadogAPIClient::AiGuard
  class AiGuardInflector < Zeitwerk::Inflector
    def camelize(basename, abspath)
      model_name = "#{abspath.match(%r{datadog_api_client/ai_guard/(v[0-9])/})&.captures&.first}.#{basename}"
      overrides[model_name] || basename.split('_').each(&:capitalize!).join
    end

    def overrides
      @overrides ||= {
        # Models
          "v2.ai_guard_action" => "AIGuardAction",
          "v2.ai_guard_confidence_threshold" => "AIGuardConfidenceThreshold",
          "v2.ai_guard_confidence_threshold_override" => "AIGuardConfidenceThresholdOverride",
          "v2.ai_guard_content_part" => "AIGuardContentPart",
          "v2.ai_guard_content_part_type" => "AIGuardContentPartType",
          "v2.ai_guard_evaluate_attributes_response" => "AIGuardEvaluateAttributesResponse",
          "v2.ai_guard_evaluate_data_response" => "AIGuardEvaluateDataResponse",
          "v2.ai_guard_evaluate_request" => "AIGuardEvaluateRequest",
          "v2.ai_guard_evaluate_request_data" => "AIGuardEvaluateRequestData",
          "v2.ai_guard_evaluate_request_data_attributes" => "AIGuardEvaluateRequestDataAttributes",
          "v2.ai_guard_evaluate_response" => "AIGuardEvaluateResponse",
          "v2.ai_guard_evaluation_type" => "AIGuardEvaluationType",
          "v2.ai_guard_extra_tag" => "AIGuardExtraTag",
          "v2.ai_guard_image_url" => "AIGuardImageURL",
          "v2.ai_guard_message" => "AIGuardMessage",
          "v2.ai_guard_message_content" => "AIGuardMessageContent",
          "v2.ai_guard_message_role" => "AIGuardMessageRole",
          "v2.ai_guard_meta" => "AIGuardMeta",
          "v2.ai_guard_redaction_replacement" => "AIGuardRedactionReplacement",
          "v2.ai_guard_scfw_findings" => "AIGuardScfwFindings",
          "v2.ai_guard_scfw_matched_rule" => "AIGuardScfwMatchedRule",
          "v2.ai_guard_scfw_outcome" => "AIGuardScfwOutcome",
          "v2.ai_guard_scfw_package_finding" => "AIGuardScfwPackageFinding",
          "v2.ai_guard_sds_finding" => "AIGuardSdsFinding",
          "v2.ai_guard_sds_finding_location" => "AIGuardSdsFindingLocation",
          "v2.ai_guard_tool_call" => "AIGuardToolCall",
          "v2.ai_guard_tool_call_function" => "AIGuardToolCallFunction",
          "v2.ai_guard_tool_policy_action" => "AIGuardToolPolicyAction",
          "v2.api_error_response" => "APIErrorResponse",
          "v2.jsonapi_error_item" => "JSONAPIErrorItem",
          "v2.jsonapi_error_item_source" => "JSONAPIErrorItemSource",
          "v2.jsonapi_error_response" => "JSONAPIErrorResponse",
        # APIs
        "v2.ai_guard_api" => "AIGuardAPI"
        }
    end
  end
end