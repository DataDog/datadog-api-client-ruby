require 'zeitwerk'

module DatadogAPIClient::AppApiProtection
  class AppApiProtectionInflector < Zeitwerk::Inflector
    def camelize(basename, abspath)
      model_name = "#{abspath.match(%r{datadog_api_client/app_api_protection/(v[0-9])/})&.captures&.first}.#{basename}"
      overrides[model_name] || basename.split('_').each(&:capitalize!).join
    end

    def overrides
      @overrides ||= {
        # Models
          "v2.api_error_response" => "APIErrorResponse",
          "v2.application_security_policy_attributes" => "ApplicationSecurityPolicyAttributes",
          "v2.application_security_policy_create_attributes" => "ApplicationSecurityPolicyCreateAttributes",
          "v2.application_security_policy_create_data" => "ApplicationSecurityPolicyCreateData",
          "v2.application_security_policy_create_request" => "ApplicationSecurityPolicyCreateRequest",
          "v2.application_security_policy_data" => "ApplicationSecurityPolicyData",
          "v2.application_security_policy_list_response" => "ApplicationSecurityPolicyListResponse",
          "v2.application_security_policy_metadata" => "ApplicationSecurityPolicyMetadata",
          "v2.application_security_policy_protection_preset" => "ApplicationSecurityPolicyProtectionPreset",
          "v2.application_security_policy_response" => "ApplicationSecurityPolicyResponse",
          "v2.application_security_policy_rule_override" => "ApplicationSecurityPolicyRuleOverride",
          "v2.application_security_policy_ruleset_override" => "ApplicationSecurityPolicyRulesetOverride",
          "v2.application_security_policy_scope" => "ApplicationSecurityPolicyScope",
          "v2.application_security_policy_type" => "ApplicationSecurityPolicyType",
          "v2.application_security_policy_update_attributes" => "ApplicationSecurityPolicyUpdateAttributes",
          "v2.application_security_policy_update_data" => "ApplicationSecurityPolicyUpdateData",
          "v2.application_security_policy_update_request" => "ApplicationSecurityPolicyUpdateRequest",
          "v2.application_security_service_attributes" => "ApplicationSecurityServiceAttributes",
          "v2.application_security_service_resource" => "ApplicationSecurityServiceResource",
          "v2.application_security_services_metadata" => "ApplicationSecurityServicesMetadata",
          "v2.application_security_services_response" => "ApplicationSecurityServicesResponse",
          "v2.application_security_service_type" => "ApplicationSecurityServiceType",
          "v2.application_security_waf_custom_rule_action" => "ApplicationSecurityWafCustomRuleAction",
          "v2.application_security_waf_custom_rule_action_action" => "ApplicationSecurityWafCustomRuleActionAction",
          "v2.application_security_waf_custom_rule_action_parameters" => "ApplicationSecurityWafCustomRuleActionParameters",
          "v2.application_security_waf_custom_rule_attributes" => "ApplicationSecurityWafCustomRuleAttributes",
          "v2.application_security_waf_custom_rule_condition" => "ApplicationSecurityWafCustomRuleCondition",
          "v2.application_security_waf_custom_rule_condition_input" => "ApplicationSecurityWafCustomRuleConditionInput",
          "v2.application_security_waf_custom_rule_condition_input_address" => "ApplicationSecurityWafCustomRuleConditionInputAddress",
          "v2.application_security_waf_custom_rule_condition_operator" => "ApplicationSecurityWafCustomRuleConditionOperator",
          "v2.application_security_waf_custom_rule_condition_options" => "ApplicationSecurityWafCustomRuleConditionOptions",
          "v2.application_security_waf_custom_rule_condition_parameters" => "ApplicationSecurityWafCustomRuleConditionParameters",
          "v2.application_security_waf_custom_rule_condition_parameters_type" => "ApplicationSecurityWafCustomRuleConditionParametersType",
          "v2.application_security_waf_custom_rule_create_attributes" => "ApplicationSecurityWafCustomRuleCreateAttributes",
          "v2.application_security_waf_custom_rule_create_data" => "ApplicationSecurityWafCustomRuleCreateData",
          "v2.application_security_waf_custom_rule_create_request" => "ApplicationSecurityWafCustomRuleCreateRequest",
          "v2.application_security_waf_custom_rule_data" => "ApplicationSecurityWafCustomRuleData",
          "v2.application_security_waf_custom_rule_list_response" => "ApplicationSecurityWafCustomRuleListResponse",
          "v2.application_security_waf_custom_rule_metadata" => "ApplicationSecurityWafCustomRuleMetadata",
          "v2.application_security_waf_custom_rule_output" => "ApplicationSecurityWafCustomRuleOutput",
          "v2.application_security_waf_custom_rule_output_attribute" => "ApplicationSecurityWafCustomRuleOutputAttribute",
          "v2.application_security_waf_custom_rule_output_attribute_value" => "ApplicationSecurityWafCustomRuleOutputAttributeValue",
          "v2.application_security_waf_custom_rule_policy" => "ApplicationSecurityWafCustomRulePolicy",
          "v2.application_security_waf_custom_rule_response" => "ApplicationSecurityWafCustomRuleResponse",
          "v2.application_security_waf_custom_rule_scope" => "ApplicationSecurityWafCustomRuleScope",
          "v2.application_security_waf_custom_rule_tags" => "ApplicationSecurityWafCustomRuleTags",
          "v2.application_security_waf_custom_rule_tags_category" => "ApplicationSecurityWafCustomRuleTagsCategory",
          "v2.application_security_waf_custom_rule_transformer" => "ApplicationSecurityWafCustomRuleTransformer",
          "v2.application_security_waf_custom_rule_type" => "ApplicationSecurityWafCustomRuleType",
          "v2.application_security_waf_custom_rule_update_attributes" => "ApplicationSecurityWafCustomRuleUpdateAttributes",
          "v2.application_security_waf_custom_rule_update_data" => "ApplicationSecurityWafCustomRuleUpdateData",
          "v2.application_security_waf_custom_rule_update_request" => "ApplicationSecurityWafCustomRuleUpdateRequest",
          "v2.application_security_waf_exclusion_filter_attributes" => "ApplicationSecurityWafExclusionFilterAttributes",
          "v2.application_security_waf_exclusion_filter_condition" => "ApplicationSecurityWafExclusionFilterCondition",
          "v2.application_security_waf_exclusion_filter_condition_operator" => "ApplicationSecurityWafExclusionFilterConditionOperator",
          "v2.application_security_waf_exclusion_filter_condition_parameters" => "ApplicationSecurityWafExclusionFilterConditionParameters",
          "v2.application_security_waf_exclusion_filter_create_attributes" => "ApplicationSecurityWafExclusionFilterCreateAttributes",
          "v2.application_security_waf_exclusion_filter_create_data" => "ApplicationSecurityWafExclusionFilterCreateData",
          "v2.application_security_waf_exclusion_filter_create_request" => "ApplicationSecurityWafExclusionFilterCreateRequest",
          "v2.application_security_waf_exclusion_filter_input" => "ApplicationSecurityWafExclusionFilterInput",
          "v2.application_security_waf_exclusion_filter_metadata" => "ApplicationSecurityWafExclusionFilterMetadata",
          "v2.application_security_waf_exclusion_filter_on_match" => "ApplicationSecurityWafExclusionFilterOnMatch",
          "v2.application_security_waf_exclusion_filter_resource" => "ApplicationSecurityWafExclusionFilterResource",
          "v2.application_security_waf_exclusion_filter_response" => "ApplicationSecurityWafExclusionFilterResponse",
          "v2.application_security_waf_exclusion_filter_rules_target" => "ApplicationSecurityWafExclusionFilterRulesTarget",
          "v2.application_security_waf_exclusion_filter_rules_target_tags" => "ApplicationSecurityWafExclusionFilterRulesTargetTags",
          "v2.application_security_waf_exclusion_filter_scope" => "ApplicationSecurityWafExclusionFilterScope",
          "v2.application_security_waf_exclusion_filters_response" => "ApplicationSecurityWafExclusionFiltersResponse",
          "v2.application_security_waf_exclusion_filter_type" => "ApplicationSecurityWafExclusionFilterType",
          "v2.application_security_waf_exclusion_filter_update_attributes" => "ApplicationSecurityWafExclusionFilterUpdateAttributes",
          "v2.application_security_waf_exclusion_filter_update_data" => "ApplicationSecurityWafExclusionFilterUpdateData",
          "v2.application_security_waf_exclusion_filter_update_request" => "ApplicationSecurityWafExclusionFilterUpdateRequest",
          "v2.jsonapi_error_item" => "JSONAPIErrorItem",
          "v2.jsonapi_error_item_source" => "JSONAPIErrorItemSource",
          "v2.jsonapi_error_response" => "JSONAPIErrorResponse",
        # APIs
        "v2.application_security_api" => "ApplicationSecurityAPI"
        }
    end
  end
end