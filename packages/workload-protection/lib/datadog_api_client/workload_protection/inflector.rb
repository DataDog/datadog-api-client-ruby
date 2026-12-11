require 'zeitwerk'

module DatadogAPIClient::WorkloadProtection
  class WorkloadProtectionInflector < Zeitwerk::Inflector
    def camelize(basename, abspath)
      model_name = "#{abspath.match(%r{datadog_api_client/workload_protection/(v[0-9])/})&.captures&.first}.#{basename}"
      overrides[model_name] || basename.split('_').each(&:capitalize!).join
    end

    def overrides
      @overrides ||= {
        # Models
          "v2.api_error_response" => "APIErrorResponse",
          "v2.cloud_workload_security_agent_policies_list_response" => "CloudWorkloadSecurityAgentPoliciesListResponse",
          "v2.cloud_workload_security_agent_policy_attributes" => "CloudWorkloadSecurityAgentPolicyAttributes",
          "v2.cloud_workload_security_agent_policy_create_attributes" => "CloudWorkloadSecurityAgentPolicyCreateAttributes",
          "v2.cloud_workload_security_agent_policy_create_data" => "CloudWorkloadSecurityAgentPolicyCreateData",
          "v2.cloud_workload_security_agent_policy_create_request" => "CloudWorkloadSecurityAgentPolicyCreateRequest",
          "v2.cloud_workload_security_agent_policy_data" => "CloudWorkloadSecurityAgentPolicyData",
          "v2.cloud_workload_security_agent_policy_response" => "CloudWorkloadSecurityAgentPolicyResponse",
          "v2.cloud_workload_security_agent_policy_type" => "CloudWorkloadSecurityAgentPolicyType",
          "v2.cloud_workload_security_agent_policy_update_attributes" => "CloudWorkloadSecurityAgentPolicyUpdateAttributes",
          "v2.cloud_workload_security_agent_policy_update_data" => "CloudWorkloadSecurityAgentPolicyUpdateData",
          "v2.cloud_workload_security_agent_policy_updater_attributes" => "CloudWorkloadSecurityAgentPolicyUpdaterAttributes",
          "v2.cloud_workload_security_agent_policy_update_request" => "CloudWorkloadSecurityAgentPolicyUpdateRequest",
          "v2.cloud_workload_security_agent_policy_version" => "CloudWorkloadSecurityAgentPolicyVersion",
          "v2.cloud_workload_security_agent_rule_action" => "CloudWorkloadSecurityAgentRuleAction",
          "v2.cloud_workload_security_agent_rule_action_core_dump" => "CloudWorkloadSecurityAgentRuleActionCoreDump",
          "v2.cloud_workload_security_agent_rule_action_hash" => "CloudWorkloadSecurityAgentRuleActionHash",
          "v2.cloud_workload_security_agent_rule_action_log" => "CloudWorkloadSecurityAgentRuleActionLog",
          "v2.cloud_workload_security_agent_rule_action_metadata" => "CloudWorkloadSecurityAgentRuleActionMetadata",
          "v2.cloud_workload_security_agent_rule_action_network_filter" => "CloudWorkloadSecurityAgentRuleActionNetworkFilter",
          "v2.cloud_workload_security_agent_rule_action_set" => "CloudWorkloadSecurityAgentRuleActionSet",
          "v2.cloud_workload_security_agent_rule_action_set_value" => "CloudWorkloadSecurityAgentRuleActionSetValue",
          "v2.cloud_workload_security_agent_rule_attributes" => "CloudWorkloadSecurityAgentRuleAttributes",
          "v2.cloud_workload_security_agent_rule_create_attributes" => "CloudWorkloadSecurityAgentRuleCreateAttributes",
          "v2.cloud_workload_security_agent_rule_create_data" => "CloudWorkloadSecurityAgentRuleCreateData",
          "v2.cloud_workload_security_agent_rule_create_request" => "CloudWorkloadSecurityAgentRuleCreateRequest",
          "v2.cloud_workload_security_agent_rule_creator_attributes" => "CloudWorkloadSecurityAgentRuleCreatorAttributes",
          "v2.cloud_workload_security_agent_rule_data" => "CloudWorkloadSecurityAgentRuleData",
          "v2.cloud_workload_security_agent_rule_kill" => "CloudWorkloadSecurityAgentRuleKill",
          "v2.cloud_workload_security_agent_rule_response" => "CloudWorkloadSecurityAgentRuleResponse",
          "v2.cloud_workload_security_agent_rules_list_response" => "CloudWorkloadSecurityAgentRulesListResponse",
          "v2.cloud_workload_security_agent_rule_type" => "CloudWorkloadSecurityAgentRuleType",
          "v2.cloud_workload_security_agent_rule_update_attributes" => "CloudWorkloadSecurityAgentRuleUpdateAttributes",
          "v2.cloud_workload_security_agent_rule_update_data" => "CloudWorkloadSecurityAgentRuleUpdateData",
          "v2.cloud_workload_security_agent_rule_updater_attributes" => "CloudWorkloadSecurityAgentRuleUpdaterAttributes",
          "v2.cloud_workload_security_agent_rule_update_request" => "CloudWorkloadSecurityAgentRuleUpdateRequest",
          "v2.jsonapi_error_item" => "JSONAPIErrorItem",
          "v2.jsonapi_error_item_source" => "JSONAPIErrorItemSource",
          "v2.jsonapi_error_response" => "JSONAPIErrorResponse",
        # APIs
        "v2.csm_threats_api" => "CSMThreatsAPI"
        }
    end
  end
end