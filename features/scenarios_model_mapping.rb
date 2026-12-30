ScenariosModelMappings = {
    "v1.CreateAPIKey" => {
            "body" => "ApiKey",
    },
    "v1.DeleteAPIKey" => {
            "key" => "String",
    },
    "v1.GetAPIKey" => {
            "key" => "String",
    },
    "v1.UpdateAPIKey" => {
            "key" => "String",
            "body" => "ApiKey",
    },
    "v1.CreateApplicationKey" => {
            "body" => "ApplicationKey",
    },
    "v1.DeleteApplicationKey" => {
            "key" => "String",
    },
    "v1.GetApplicationKey" => {
            "key" => "String",
    },
    "v1.UpdateApplicationKey" => {
            "key" => "String",
            "body" => "ApplicationKey",
    },
    "v1.SubmitServiceCheck" => {
            "body" => "Array<ServiceCheck>",
    },
    "v1.DeleteDashboards" => {
            "body" => "DashboardBulkDeleteRequest",
    },
    "v1.ListDashboards" => {
            "filter_shared" => "Boolean",
            "filter_deleted" => "Boolean",
            "count" => "Integer",
            "start" => "Integer",
    },
    "v1.RestoreDashboards" => {
            "body" => "DashboardRestoreRequest",
    },
    "v1.CreateDashboard" => {
            "body" => "Dashboard",
    },
    "v1.CreatePublicDashboard" => {
            "body" => "SharedDashboard",
    },
    "v1.DeletePublicDashboard" => {
            "token" => "String",
    },
    "v1.GetPublicDashboard" => {
            "token" => "String",
    },
    "v1.UpdatePublicDashboard" => {
            "token" => "String",
            "body" => "SharedDashboardUpdateRequest",
    },
    "v1.DeletePublicDashboardInvitation" => {
            "token" => "String",
            "body" => "SharedDashboardInvites",
    },
    "v1.GetPublicDashboardInvitations" => {
            "token" => "String",
            "page_size" => "Integer",
            "page_number" => "Integer",
    },
    "v1.SendPublicDashboardInvitation" => {
            "token" => "String",
            "body" => "SharedDashboardInvites",
    },
    "v1.DeleteDashboard" => {
            "dashboard_id" => "String",
    },
    "v1.GetDashboard" => {
            "dashboard_id" => "String",
    },
    "v1.UpdateDashboard" => {
            "dashboard_id" => "String",
            "body" => "Dashboard",
    },
    "v1.CreateDashboardList" => {
            "body" => "DashboardList",
    },
    "v1.DeleteDashboardList" => {
            "list_id" => "Integer",
    },
    "v1.GetDashboardList" => {
            "list_id" => "Integer",
    },
    "v1.UpdateDashboardList" => {
            "list_id" => "Integer",
            "body" => "DashboardList",
    },
    "v1.SubmitDistributionPoints" => {
            "content_encoding" => "DistributionPointsContentEncoding",
            "body" => "DistributionPointsPayload",
    },
    "v1.ListActiveMetrics" => {
            "from" => "Integer",
            "host" => "String",
            "tag_filter" => "String",
    },
    "v1.GetMetricMetadata" => {
            "metric_name" => "String",
    },
    "v1.UpdateMetricMetadata" => {
            "metric_name" => "String",
            "body" => "MetricMetadata",
    },
    "v1.QueryMetrics" => {
            "from" => "Integer",
            "to" => "Integer",
            "query" => "String",
    },
    "v1.ListMetrics" => {
            "q" => "String",
    },
    "v1.SubmitMetrics" => {
            "content_encoding" => "MetricContentEncoding",
            "body" => "MetricsPayload",
    },
    "v1.ListDowntimes" => {
            "current_only" => "Boolean",
            "with_creator" => "Boolean",
    },
    "v1.CreateDowntime" => {
            "body" => "Downtime",
    },
    "v1.CancelDowntimesByScope" => {
            "body" => "CancelDowntimesByScopeRequest",
    },
    "v1.CancelDowntime" => {
            "downtime_id" => "Integer",
    },
    "v1.GetDowntime" => {
            "downtime_id" => "Integer",
    },
    "v1.UpdateDowntime" => {
            "downtime_id" => "Integer",
            "body" => "Downtime",
    },
    "v1.ListMonitorDowntimes" => {
            "monitor_id" => "Integer",
    },
    "v1.ListEvents" => {
            "start" => "Integer",
            "_end" => "Integer",
            "priority" => "EventPriority",
            "sources" => "String",
            "tags" => "String",
            "unaggregated" => "Boolean",
            "exclude_aggregate" => "Boolean",
            "page" => "Integer",
    },
    "v1.CreateEvent" => {
            "body" => "EventCreateRequest",
    },
    "v1.GetEvent" => {
            "event_id" => "Integer",
    },
    "v1.GetGraphSnapshot" => {
            "metric_query" => "String",
            "start" => "Integer",
            "_end" => "Integer",
            "event_query" => "String",
            "graph_def" => "String",
            "title" => "String",
            "height" => "Integer",
            "width" => "Integer",
    },
    "v1.MuteHost" => {
            "host_name" => "String",
            "body" => "HostMuteSettings",
    },
    "v1.UnmuteHost" => {
            "host_name" => "String",
    },
    "v1.ListHosts" => {
            "filter" => "String",
            "sort_field" => "String",
            "sort_dir" => "String",
            "start" => "Integer",
            "count" => "Integer",
            "from" => "Integer",
            "include_muted_hosts_data" => "Boolean",
            "include_hosts_metadata" => "Boolean",
    },
    "v1.GetHostTotals" => {
            "from" => "Integer",
    },
    "v1.DeleteAWSAccount" => {
            "body" => "AWSAccountDeleteRequest",
    },
    "v1.ListAWSAccounts" => {
            "account_id" => "String",
            "role_name" => "String",
            "access_key_id" => "String",
    },
    "v1.CreateAWSAccount" => {
            "body" => "AWSAccount",
    },
    "v1.UpdateAWSAccount" => {
            "account_id" => "String",
            "role_name" => "String",
            "access_key_id" => "String",
            "body" => "AWSAccount",
    },
    "v1.DeleteAWSEventBridgeSource" => {
            "body" => "AWSEventBridgeDeleteRequest",
    },
    "v1.CreateAWSEventBridgeSource" => {
            "body" => "AWSEventBridgeCreateRequest",
    },
    "v1.DeleteAWSTagFilter" => {
            "body" => "AWSTagFilterDeleteRequest",
    },
    "v1.ListAWSTagFilters" => {
            "account_id" => "String",
    },
    "v1.CreateAWSTagFilter" => {
            "body" => "AWSTagFilterCreateRequest",
    },
    "v1.CreateNewAWSExternalID" => {
            "body" => "AWSAccount",
    },
    "v1.DeleteAWSLambdaARN" => {
            "body" => "AWSAccountAndLambdaRequest",
    },
    "v1.CreateAWSLambdaARN" => {
            "body" => "AWSAccountAndLambdaRequest",
    },
    "v1.CheckAWSLogsLambdaAsync" => {
            "body" => "AWSAccountAndLambdaRequest",
    },
    "v1.EnableAWSLogServices" => {
            "body" => "AWSLogsServicesRequest",
    },
    "v1.CheckAWSLogsServicesAsync" => {
            "body" => "AWSLogsServicesRequest",
    },
    "v1.DeleteAzureIntegration" => {
            "body" => "AzureAccount",
    },
    "v1.CreateAzureIntegration" => {
            "body" => "AzureAccount",
    },
    "v1.UpdateAzureIntegration" => {
            "body" => "AzureAccount",
    },
    "v1.UpdateAzureHostFilters" => {
            "body" => "AzureAccount",
    },
    "v1.DeleteGCPIntegration" => {
            "body" => "GCPAccount",
    },
    "v1.CreateGCPIntegration" => {
            "body" => "GCPAccount",
    },
    "v1.UpdateGCPIntegration" => {
            "body" => "GCPAccount",
    },
    "v1.CreatePagerDutyIntegrationService" => {
            "body" => "PagerDutyService",
    },
    "v1.DeletePagerDutyIntegrationService" => {
            "service_name" => "String",
    },
    "v1.GetPagerDutyIntegrationService" => {
            "service_name" => "String",
    },
    "v1.UpdatePagerDutyIntegrationService" => {
            "service_name" => "String",
            "body" => "PagerDutyServiceKey",
    },
    "v1.GetSlackIntegrationChannels" => {
            "account_name" => "String",
    },
    "v1.CreateSlackIntegrationChannel" => {
            "account_name" => "String",
            "body" => "SlackIntegrationChannel",
    },
    "v1.RemoveSlackIntegrationChannel" => {
            "account_name" => "String",
            "channel_name" => "String",
    },
    "v1.GetSlackIntegrationChannel" => {
            "account_name" => "String",
            "channel_name" => "String",
    },
    "v1.UpdateSlackIntegrationChannel" => {
            "account_name" => "String",
            "channel_name" => "String",
            "body" => "SlackIntegrationChannel",
    },
    "v1.CreateWebhooksIntegrationCustomVariable" => {
            "body" => "WebhooksIntegrationCustomVariable",
    },
    "v1.DeleteWebhooksIntegrationCustomVariable" => {
            "custom_variable_name" => "String",
    },
    "v1.GetWebhooksIntegrationCustomVariable" => {
            "custom_variable_name" => "String",
    },
    "v1.UpdateWebhooksIntegrationCustomVariable" => {
            "custom_variable_name" => "String",
            "body" => "WebhooksIntegrationCustomVariableUpdateRequest",
    },
    "v1.CreateWebhooksIntegration" => {
            "body" => "WebhooksIntegration",
    },
    "v1.DeleteWebhooksIntegration" => {
            "webhook_name" => "String",
    },
    "v1.GetWebhooksIntegration" => {
            "webhook_name" => "String",
    },
    "v1.UpdateWebhooksIntegration" => {
            "webhook_name" => "String",
            "body" => "WebhooksIntegrationUpdateRequest",
    },
    "v1.ListLogs" => {
            "body" => "LogsListRequest",
    },
    "v1.SubmitLog" => {
            "content_encoding" => "ContentEncoding",
            "ddtags" => "String",
            "body" => "Array<HTTPLogItem>",
    },
    "v1.UpdateLogsIndexOrder" => {
            "body" => "LogsIndexesOrder",
    },
    "v1.CreateLogsIndex" => {
            "body" => "LogsIndex",
    },
    "v1.DeleteLogsIndex" => {
            "name" => "String",
    },
    "v1.GetLogsIndex" => {
            "name" => "String",
    },
    "v1.UpdateLogsIndex" => {
            "name" => "String",
            "body" => "LogsIndexUpdateRequest",
    },
    "v1.UpdateLogsPipelineOrder" => {
            "body" => "LogsPipelinesOrder",
    },
    "v1.CreateLogsPipeline" => {
            "body" => "LogsPipeline",
    },
    "v1.DeleteLogsPipeline" => {
            "pipeline_id" => "String",
    },
    "v1.GetLogsPipeline" => {
            "pipeline_id" => "String",
    },
    "v1.UpdateLogsPipeline" => {
            "pipeline_id" => "String",
            "body" => "LogsPipeline",
    },
    "v1.ListMonitors" => {
            "group_states" => "String",
            "name" => "String",
            "tags" => "String",
            "monitor_tags" => "String",
            "with_downtimes" => "Boolean",
            "id_offset" => "Integer",
            "page" => "Integer",
            "page_size" => "Integer",
    },
    "v1.CreateMonitor" => {
            "body" => "Monitor",
    },
    "v1.CheckCanDeleteMonitor" => {
            "monitor_ids" => "Array<Integer>",
    },
    "v1.SearchMonitorGroups" => {
            "query" => "String",
            "page" => "Integer",
            "per_page" => "Integer",
            "sort" => "String",
    },
    "v1.SearchMonitors" => {
            "query" => "String",
            "page" => "Integer",
            "per_page" => "Integer",
            "sort" => "String",
    },
    "v1.ValidateMonitor" => {
            "body" => "Monitor",
    },
    "v1.DeleteMonitor" => {
            "monitor_id" => "Integer",
            "force" => "String",
    },
    "v1.GetMonitor" => {
            "monitor_id" => "Integer",
            "group_states" => "String",
            "with_downtimes" => "Boolean",
            "with_assets" => "Boolean",
    },
    "v1.UpdateMonitor" => {
            "monitor_id" => "Integer",
            "body" => "MonitorUpdateRequest",
    },
    "v1.ValidateExistingMonitor" => {
            "monitor_id" => "Integer",
            "body" => "Monitor",
    },
    "v1.ListNotebooks" => {
            "author_handle" => "String",
            "exclude_author_handle" => "String",
            "start" => "Integer",
            "count" => "Integer",
            "sort_field" => "String",
            "sort_dir" => "String",
            "query" => "String",
            "include_cells" => "Boolean",
            "is_template" => "Boolean",
            "type" => "String",
    },
    "v1.CreateNotebook" => {
            "body" => "NotebookCreateRequest",
    },
    "v1.DeleteNotebook" => {
            "notebook_id" => "Integer",
    },
    "v1.GetNotebook" => {
            "notebook_id" => "Integer",
    },
    "v1.UpdateNotebook" => {
            "notebook_id" => "Integer",
            "body" => "NotebookUpdateRequest",
    },
    "v1.CreateChildOrg" => {
            "body" => "OrganizationCreateBody",
    },
    "v1.GetOrg" => {
            "public_id" => "String",
    },
    "v1.UpdateOrg" => {
            "public_id" => "String",
            "body" => "Organization",
    },
    "v1.DowngradeOrg" => {
            "public_id" => "String",
    },
    "v1.UploadIdPForOrg" => {
            "public_id" => "String",
            "idp_file" => "File",
    },
    "v1.AddSecurityMonitoringSignalToIncident" => {
            "signal_id" => "String",
            "body" => "AddSignalToIncidentRequest",
    },
    "v1.EditSecurityMonitoringSignalAssignee" => {
            "signal_id" => "String",
            "body" => "SignalAssigneeUpdateRequest",
    },
    "v1.EditSecurityMonitoringSignalState" => {
            "signal_id" => "String",
            "body" => "SignalStateUpdateRequest",
    },
    "v1.ListSLOs" => {
            "ids" => "String",
            "query" => "String",
            "tags_query" => "String",
            "metrics_query" => "String",
            "limit" => "Integer",
            "offset" => "Integer",
            "is_deleted" => "Boolean",
    },
    "v1.CreateSLO" => {
            "body" => "ServiceLevelObjectiveRequest",
    },
    "v1.DeleteSLOTimeframeInBulk" => {
            "body" => "Hash<String, Array<SLOTimeframe>>",
    },
    "v1.CheckCanDeleteSLO" => {
            "ids" => "String",
    },
    "v1.SearchSLO" => {
            "query" => "String",
            "page_size" => "Integer",
            "page_number" => "Integer",
            "include_facets" => "Boolean",
    },
    "v1.DeleteSLO" => {
            "slo_id" => "String",
            "force" => "String",
    },
    "v1.GetSLO" => {
            "slo_id" => "String",
            "with_configured_alert_ids" => "Boolean",
    },
    "v1.UpdateSLO" => {
            "slo_id" => "String",
            "body" => "ServiceLevelObjective",
    },
    "v1.GetSLOCorrections" => {
            "slo_id" => "String",
    },
    "v1.GetSLOHistory" => {
            "slo_id" => "String",
            "from_ts" => "Integer",
            "to_ts" => "Integer",
            "target" => "Float",
            "apply_correction" => "Boolean",
    },
    "v1.ListSLOCorrection" => {
            "offset" => "Integer",
            "limit" => "Integer",
    },
    "v1.CreateSLOCorrection" => {
            "body" => "SLOCorrectionCreateRequest",
    },
    "v1.DeleteSLOCorrection" => {
            "slo_correction_id" => "String",
    },
    "v1.GetSLOCorrection" => {
            "slo_correction_id" => "String",
    },
    "v1.UpdateSLOCorrection" => {
            "slo_correction_id" => "String",
            "body" => "SLOCorrectionUpdateRequest",
    },
    "v1.GetSyntheticsCIBatch" => {
            "batch_id" => "String",
    },
    "v1.CreatePrivateLocation" => {
            "body" => "SyntheticsPrivateLocation",
    },
    "v1.DeletePrivateLocation" => {
            "location_id" => "String",
    },
    "v1.GetPrivateLocation" => {
            "location_id" => "String",
    },
    "v1.UpdatePrivateLocation" => {
            "location_id" => "String",
            "body" => "SyntheticsPrivateLocation",
    },
    "v1.ListTests" => {
            "page_size" => "Integer",
            "page_number" => "Integer",
    },
    "v1.CreateSyntheticsAPITest" => {
            "body" => "SyntheticsAPITest",
    },
    "v1.GetAPITest" => {
            "public_id" => "String",
    },
    "v1.UpdateAPITest" => {
            "public_id" => "String",
            "body" => "SyntheticsAPITest",
    },
    "v1.CreateSyntheticsBrowserTest" => {
            "body" => "SyntheticsBrowserTest",
    },
    "v1.GetBrowserTest" => {
            "public_id" => "String",
    },
    "v1.UpdateBrowserTest" => {
            "public_id" => "String",
            "body" => "SyntheticsBrowserTest",
    },
    "v1.GetBrowserTestLatestResults" => {
            "public_id" => "String",
            "from_ts" => "Integer",
            "to_ts" => "Integer",
            "probe_dc" => "Array<String>",
    },
    "v1.GetBrowserTestResult" => {
            "public_id" => "String",
            "result_id" => "String",
    },
    "v1.DeleteTests" => {
            "body" => "SyntheticsDeleteTestsPayload",
    },
    "v1.CreateSyntheticsMobileTest" => {
            "body" => "SyntheticsMobileTest",
    },
    "v1.GetMobileTest" => {
            "public_id" => "String",
    },
    "v1.UpdateMobileTest" => {
            "public_id" => "String",
            "body" => "SyntheticsMobileTest",
    },
    "v1.SearchTests" => {
            "text" => "String",
            "include_full_config" => "Boolean",
            "facets_only" => "Boolean",
            "start" => "Integer",
            "count" => "Integer",
            "sort" => "String",
    },
    "v1.TriggerTests" => {
            "body" => "SyntheticsTriggerBody",
    },
    "v1.TriggerCITests" => {
            "body" => "SyntheticsCITestBody",
    },
    "v1.FetchUptimes" => {
            "body" => "SyntheticsFetchUptimesPayload",
    },
    "v1.GetTest" => {
            "public_id" => "String",
    },
    "v1.PatchTest" => {
            "public_id" => "String",
            "body" => "SyntheticsPatchTestBody",
    },
    "v1.GetAPITestLatestResults" => {
            "public_id" => "String",
            "from_ts" => "Integer",
            "to_ts" => "Integer",
            "probe_dc" => "Array<String>",
    },
    "v1.GetAPITestResult" => {
            "public_id" => "String",
            "result_id" => "String",
    },
    "v1.UpdateTestPauseStatus" => {
            "public_id" => "String",
            "body" => "SyntheticsUpdateTestPauseStatusPayload",
    },
    "v1.CreateGlobalVariable" => {
            "body" => "SyntheticsGlobalVariableRequest",
    },
    "v1.DeleteGlobalVariable" => {
            "variable_id" => "String",
    },
    "v1.GetGlobalVariable" => {
            "variable_id" => "String",
    },
    "v1.EditGlobalVariable" => {
            "variable_id" => "String",
            "body" => "SyntheticsGlobalVariableRequest",
    },
    "v1.ListHostTags" => {
            "source" => "String",
    },
    "v1.DeleteHostTags" => {
            "host_name" => "String",
            "source" => "String",
    },
    "v1.GetHostTags" => {
            "host_name" => "String",
            "source" => "String",
    },
    "v1.CreateHostTags" => {
            "host_name" => "String",
            "source" => "String",
            "body" => "HostTags",
    },
    "v1.UpdateHostTags" => {
            "host_name" => "String",
            "source" => "String",
            "body" => "HostTags",
    },
    "v1.GetUsageBillableSummary" => {
            "month" => "Time",
            "include_connected_accounts" => "Boolean",
    },
    "v1.GetHourlyUsageAttribution" => {
            "start_hr" => "Time",
            "end_hr" => "Time",
            "usage_type" => "HourlyUsageAttributionUsageType",
            "next_record_id" => "String",
            "tag_breakdown_keys" => "String",
            "include_descendants" => "Boolean",
    },
    "v1.GetUsageLogsByIndex" => {
            "start_hr" => "Time",
            "end_hr" => "Time",
            "index_name" => "Array<String>",
    },
    "v1.GetMonthlyUsageAttribution" => {
            "start_month" => "Time",
            "end_month" => "Time",
            "fields" => "MonthlyUsageAttributionSupportedMetrics",
            "sort_direction" => "UsageSortDirection",
            "sort_name" => "MonthlyUsageAttributionSupportedMetrics",
            "tag_breakdown_keys" => "String",
            "next_record_id" => "String",
            "include_descendants" => "Boolean",
    },
    "v1.GetUsageSummary" => {
            "start_month" => "Time",
            "end_month" => "Time",
            "include_org_details" => "Boolean",
            "include_connected_accounts" => "Boolean",
    },
    "v1.GetUsageTopAvgMetrics" => {
            "month" => "Time",
            "day" => "Time",
            "names" => "Array<String>",
            "limit" => "Integer",
            "next_record_id" => "String",
    },
    "v1.CreateUser" => {
            "body" => "User",
    },
    "v1.DisableUser" => {
            "user_handle" => "String",
    },
    "v1.GetUser" => {
            "user_handle" => "String",
    },
    "v1.UpdateUser" => {
            "user_handle" => "String",
            "body" => "User",
    },
    "v2.ListFleetAgentTracers" => {
            "agent_key" => "String",
            "page_number" => "Integer",
            "page_size" => "Integer",
            "sort_attribute" => "String",
            "sort_descending" => "Boolean",
    },
    "v2.CreateFleetSchedule" => {
            "body" => "FleetScheduleCreateRequest",
    },
    "v2.DeleteFleetSchedule" => {
            "id" => "String",
    },
    "v2.UpdateFleetSchedule" => {
            "id" => "String",
            "body" => "FleetSchedulePatchRequest",
    },
    "v2.TriggerFleetSchedule" => {
            "id" => "String",
    },
    "v2.ListFleetTracers" => {
            "page_number" => "Integer",
            "page_size" => "Integer",
            "sort_attribute" => "String",
            "sort_descending" => "Boolean",
            "filter" => "String",
    },
    "v2.ListFleetAccessScopesV2" => {
            "page_number" => "Integer",
            "page_size" => "Integer",
    },
    "v2.CreateFleetAccessScopeV2" => {
            "body" => "FleetAccessScopeCreateRequest",
    },
    "v2.DeleteFleetAccessScopeV2" => {
            "id" => "UUID",
    },
    "v2.GetFleetAccessScopeV2" => {
            "id" => "UUID",
    },
    "v2.UpdateFleetAccessScopeV2" => {
            "id" => "UUID",
            "body" => "FleetAccessScopeUpdateRequest",
    },
    "v2.ListFleetAgentsV2" => {
            "page_number" => "Integer",
            "page_size" => "Integer",
            "filter" => "String",
            "tags" => "String",
            "sort_attribute" => "String",
            "sort_descending" => "Boolean",
    },
    "v2.GetFleetAgentDetailV2" => {
            "agent_key" => "String",
            "include" => "String",
    },
    "v2.CreateFleetConfigPolicyV2" => {
            "body" => "FleetConfigPolicyV2CreateRequest",
    },
    "v2.DeleteFleetConfigPolicyV2" => {
            "id" => "String",
    },
    "v2.GetFleetConfigPolicyV2" => {
            "id" => "String",
    },
    "v2.UpdateFleetConfigPolicyV2" => {
            "id" => "String",
            "body" => "FleetConfigPolicyV2UpdateRequest",
    },
    "v2.ListFleetDeploymentsV2" => {
            "page_size" => "Integer",
            "page_number" => "Integer",
            "sort" => "String",
            "ascending" => "Boolean",
            "filter" => "String",
    },
    "v2.CreateFleetDeploymentConfigureV2" => {
            "body" => "FleetDeploymentConfigureV2CreateRequest",
    },
    "v2.CreateFleetDeploymentUpgradeV2" => {
            "body" => "FleetDeploymentPackageUpgradeV2CreateRequest",
    },
    "v2.GetFleetDeploymentV2" => {
            "deployment_id" => "String",
    },
    "v2.CancelFleetDeploymentV2" => {
            "deployment_id" => "String",
    },
    "v2.GetFleetScheduleV2" => {
            "id" => "String",
    },
    "v2.CreateDatastore" => {
            "body" => "CreateAppsDatastoreRequest",
    },
    "v2.DeleteDatastore" => {
            "datastore_id" => "String",
    },
    "v2.GetDatastore" => {
            "datastore_id" => "String",
    },
    "v2.UpdateDatastore" => {
            "datastore_id" => "String",
            "body" => "UpdateAppsDatastoreRequest",
    },
    "v2.DeleteDatastoreItem" => {
            "datastore_id" => "String",
            "body" => "DeleteAppsDatastoreItemRequest",
    },
    "v2.ListDatastoreItems" => {
            "datastore_id" => "String",
            "filter" => "String",
            "item_key" => "String",
            "page_limit" => "Integer",
            "page_offset" => "Integer",
            "sort" => "String",
    },
    "v2.UpdateDatastoreItem" => {
            "datastore_id" => "String",
            "body" => "UpdateAppsDatastoreItemRequest",
    },
    "v2.BulkDeleteDatastoreItems" => {
            "datastore_id" => "String",
            "body" => "BulkDeleteAppsDatastoreItemsRequest",
    },
    "v2.BulkWriteDatastoreItems" => {
            "datastore_id" => "String",
            "body" => "BulkPutAppsDatastoreItemsRequest",
    },
    "v2.ListAppKeyRegistrations" => {
            "page_size" => "Integer",
            "page_number" => "Integer",
    },
    "v2.UnregisterAppKey" => {
            "app_key_id" => "String",
    },
    "v2.GetAppKeyRegistration" => {
            "app_key_id" => "String",
    },
    "v2.RegisterAppKey" => {
            "app_key_id" => "String",
    },
    "v2.CreateActionConnection" => {
            "body" => "CreateActionConnectionRequest",
    },
    "v2.DeleteActionConnection" => {
            "connection_id" => "String",
    },
    "v2.GetActionConnection" => {
            "connection_id" => "String",
    },
    "v2.UpdateActionConnection" => {
            "connection_id" => "String",
            "body" => "UpdateActionConnectionRequest",
    },
    "v2.ListExecutionPolicies" => {
            "page_size" => "Integer",
            "page_number" => "Integer",
            "filter_name" => "String",
            "filter_ids" => "Array<String>",
            "filter_integration" => "Array<ExecutionPolicyIntegration>",
            "filter_effects" => "Array<ExecutionPolicyEffect>",
            "filter_creator_ids" => "Array<String>",
            "sort" => "Array<String>",
    },
    "v2.CreateExecutionPolicy" => {
            "body" => "ExecutionPolicyCreateRequest",
    },
    "v2.DeleteExecutionPolicy" => {
            "policy_id" => "String",
    },
    "v2.GetExecutionPolicy" => {
            "policy_id" => "String",
    },
    "v2.UpdateExecutionPolicy" => {
            "policy_id" => "String",
            "body" => "ExecutionPolicyUpdateRequest",
    },
    "v2.ListAgentHealthHostIssues" => {
            "resource_id" => "String",
            "agent_type" => "AgentHealthAgentType",
    },
    "v2.ListAgentHealthIssues" => {
            "count_by" => "AgentHealthIssuesCountBy",
            "page_limit" => "Integer",
            "page_offset" => "Integer",
            "filter_severity" => "String",
            "filter_category" => "String",
            "filter_issue_type" => "String",
            "filter_resource_kind" => "String",
            "filter_resource_id" => "String",
    },
    "v2.GetAgentHealthIssue" => {
            "issue_id" => "String",
    },
    "v2.CreateAwsScanOptions" => {
            "body" => "AwsScanOptionsCreateRequest",
    },
    "v2.DeleteAwsScanOptions" => {
            "account_id" => "String",
    },
    "v2.GetAwsScanOptions" => {
            "account_id" => "String",
    },
    "v2.UpdateAwsScanOptions" => {
            "account_id" => "String",
            "body" => "AwsScanOptionsUpdateRequest",
    },
    "v2.CreateAzureScanOptions" => {
            "body" => "AzureScanOptions",
    },
    "v2.DeleteAzureScanOptions" => {
            "subscription_id" => "String",
    },
    "v2.GetAzureScanOptions" => {
            "subscription_id" => "String",
    },
    "v2.UpdateAzureScanOptions" => {
            "subscription_id" => "String",
            "body" => "AzureScanOptionsInputUpdate",
    },
    "v2.CreateGcpScanOptions" => {
            "body" => "GcpScanOptions",
    },
    "v2.DeleteGcpScanOptions" => {
            "project_id" => "String",
    },
    "v2.GetGcpScanOptions" => {
            "project_id" => "String",
    },
    "v2.UpdateGcpScanOptions" => {
            "project_id" => "String",
            "body" => "GcpScanOptionsInputUpdate",
    },
    "v2.CreateAwsOnDemandTask" => {
            "body" => "AwsOnDemandCreateRequest",
    },
    "v2.GetAwsOnDemandTask" => {
            "task_id" => "String",
    },
    "v2.EvaluateAIGuardRequest" => {
            "body" => "AIGuardEvaluateRequest",
    },
    "v2.CreateAIImpactUserActivity" => {
            "body" => "AIImpactUserActivityRequest",
    },
    "v2.CreateDORADeployment" => {
            "body" => "DORADeploymentRequest",
    },
    "v2.DeleteDORADeployment" => {
            "deployment_id" => "String",
    },
    "v2.PatchDORADeploymentByVersion" => {
            "body" => "DORADeploymentPatchByVersionRequest",
    },
    "v2.ListDORADeployments" => {
            "body" => "DORAListDeploymentsRequest",
    },
    "v2.GetDORADeployment" => {
            "deployment_id" => "String",
    },
    "v2.PatchDORADeployment" => {
            "deployment_id" => "String",
            "body" => "DORADeploymentPatchRequest",
    },
    "v2.CreateDORAFailure" => {
            "body" => "DORAFailureRequest",
    },
    "v2.DeleteDORAFailure" => {
            "failure_id" => "String",
    },
    "v2.ListDORAFailures" => {
            "body" => "DORAListFailuresRequest",
    },
    "v2.GetDORAFailure" => {
            "failure_id" => "String",
    },
    "v2.CreateDORAIncident" => {
            "body" => "DORAFailureRequest",
    },
    "v2.ListAnnotations" => {
            "page_id" => "String",
            "start_time" => "Integer",
            "end_time" => "Integer",
            "widget_id" => "String",
    },
    "v2.CreateAnnotation" => {
            "body" => "AnnotationCreateRequest",
    },
    "v2.GetPageAnnotations" => {
            "page_id" => "String",
            "start_time" => "Integer",
            "end_time" => "Integer",
    },
    "v2.DeleteAnnotation" => {
            "annotation_id" => "UUID",
    },
    "v2.UpdateAnnotation" => {
            "annotation_id" => "UUID",
            "body" => "AnnotationUpdateRequest",
    },
    "v2.AnonymizeUsers" => {
            "body" => "AnonymizeUsersRequest",
    },
    "v2.UpdateCurrentUser" => {
            "body" => "UserUpdateRequest",
    },
    "v2.SendInvitations" => {
            "body" => "UserInvitationsRequest",
    },
    "v2.GetInvitation" => {
            "user_invitation_uuid" => "String",
    },
    "v2.ListUsers" => {
            "page_size" => "Integer",
            "page_number" => "Integer",
            "sort" => "String",
            "sort_dir" => "QuerySortOrder",
            "filter" => "String",
            "filter_status" => "String",
    },
    "v2.CreateUser" => {
            "body" => "UserCreateRequest",
    },
    "v2.DisableUser" => {
            "user_id" => "String",
    },
    "v2.GetUser" => {
            "user_id" => "String",
    },
    "v2.UpdateUser" => {
            "user_id" => "String",
            "body" => "UserUpdateRequest",
    },
    "v2.GetUserIdentityProviders" => {
            "user_id" => "String",
    },
    "v2.DeleteUserInvitations" => {
            "user_id" => "UUID",
    },
    "v2.ListUserOrganizations" => {
            "user_id" => "String",
    },
    "v2.ListUserPermissions" => {
            "user_id" => "String",
    },
    "v2.UpdateUserIdentityProviders" => {
            "user_id" => "String",
            "body" => "UpdateUserIdentityProvidersRequest",
    },
    "v2.ListAPIKeys" => {
            "page_size" => "Integer",
            "page_number" => "Integer",
            "sort" => "APIKeysSort",
            "filter" => "String",
            "filter_created_at_start" => "String",
            "filter_created_at_end" => "String",
            "filter_modified_at_start" => "String",
            "filter_modified_at_end" => "String",
            "include" => "String",
            "filter_remote_config_read_enabled" => "Boolean",
            "filter_category" => "String",
    },
    "v2.CreateAPIKey" => {
            "body" => "APIKeyCreateRequest",
    },
    "v2.DeleteAPIKey" => {
            "api_key_id" => "String",
    },
    "v2.GetAPIKey" => {
            "api_key_id" => "String",
            "include" => "String",
    },
    "v2.UpdateAPIKey" => {
            "api_key_id" => "String",
            "body" => "APIKeyUpdateRequest",
    },
    "v2.ListApplicationKeys" => {
            "page_size" => "Integer",
            "page_number" => "Integer",
            "sort" => "ApplicationKeysSort",
            "filter" => "String",
            "filter_created_at_start" => "String",
            "filter_created_at_end" => "String",
            "filter_owned_by" => "String",
            "include" => "String",
    },
    "v2.DeleteApplicationKey" => {
            "app_key_id" => "String",
    },
    "v2.GetApplicationKey" => {
            "app_key_id" => "String",
            "include" => "String",
    },
    "v2.UpdateApplicationKey" => {
            "app_key_id" => "String",
            "body" => "ApplicationKeyUpdateRequest",
    },
    "v2.ListCurrentUserApplicationKeys" => {
            "page_size" => "Integer",
            "page_number" => "Integer",
            "sort" => "ApplicationKeysSort",
            "filter" => "String",
            "filter_created_at_start" => "String",
            "filter_created_at_end" => "String",
            "include" => "String",
    },
    "v2.CreateCurrentUserApplicationKey" => {
            "body" => "ApplicationKeyCreateRequest",
    },
    "v2.DeleteCurrentUserApplicationKey" => {
            "app_key_id" => "String",
    },
    "v2.GetCurrentUserApplicationKey" => {
            "app_key_id" => "String",
    },
    "v2.UpdateCurrentUserApplicationKey" => {
            "app_key_id" => "String",
            "body" => "ApplicationKeyUpdateRequest",
    },
    "v2.ListPersonalAccessTokens" => {
            "page_size" => "Integer",
            "page_number" => "Integer",
            "sort" => "PersonalAccessTokensSort",
            "filter" => "String",
            "filter_owned_by" => "Array<String>",
            "filter_leaked" => "Boolean",
            "include" => "Array<PersonalAccessTokensIncludeQueryParameterItem>",
    },
    "v2.CreatePersonalAccessToken" => {
            "body" => "PersonalAccessTokenCreateRequest",
    },
    "v2.RevokePersonalAccessToken" => {
            "token_id" => "String",
    },
    "v2.GetPersonalAccessToken" => {
            "token_id" => "String",
            "include" => "Array<PersonalAccessTokensIncludeQueryParameterItem>",
    },
    "v2.UpdatePersonalAccessToken" => {
            "token_id" => "String",
            "body" => "PersonalAccessTokenUpdateRequest",
    },
    "v2.ListAPIs" => {
            "query" => "String",
            "page_limit" => "Integer",
            "page_offset" => "Integer",
    },
    "v2.DeleteOpenAPI" => {
            "id" => "UUID",
    },
    "v2.GetOpenAPI" => {
            "id" => "UUID",
    },
    "v2.UpdateOpenAPI" => {
            "id" => "UUID",
            "openapi_spec_file" => "File",
    },
    "v2.CreateOpenAPI" => {
            "openapi_spec_file" => "File",
    },
    "v2.CreateSpansMetric" => {
            "body" => "SpansMetricCreateRequest",
    },
    "v2.DeleteSpansMetric" => {
            "metric_id" => "String",
    },
    "v2.GetSpansMetric" => {
            "metric_id" => "String",
    },
    "v2.UpdateSpansMetric" => {
            "metric_id" => "String",
            "body" => "SpansMetricUpdateRequest",
    },
    "v2.CreateApmRetentionFilter" => {
            "body" => "RetentionFilterCreateRequest",
    },
    "v2.ReorderApmRetentionFilters" => {
            "body" => "ReorderRetentionFiltersRequest",
    },
    "v2.DeleteApmRetentionFilter" => {
            "filter_id" => "String",
    },
    "v2.GetApmRetentionFilter" => {
            "filter_id" => "String",
    },
    "v2.UpdateApmRetentionFilter" => {
            "filter_id" => "String",
            "body" => "RetentionFilterUpdateRequest",
    },
    "v2.GetServiceList" => {
            "filter_env" => "String",
    },
    "v2.DeleteApps" => {
            "body" => "DeleteAppsRequest",
    },
    "v2.ListApps" => {
            "limit" => "Integer",
            "page" => "Integer",
            "filter_user_name" => "String",
            "filter_user_uuid" => "UUID",
            "filter_name" => "String",
            "filter_query" => "String",
            "filter_deployed" => "Boolean",
            "filter_tags" => "String",
            "filter_favorite" => "Boolean",
            "filter_self_service" => "Boolean",
            "sort" => "Array<AppsSortField>",
    },
    "v2.CreateApp" => {
            "body" => "CreateAppRequest",
    },
    "v2.DeleteApp" => {
            "app_id" => "UUID",
    },
    "v2.GetApp" => {
            "app_id" => "UUID",
            "version" => "String",
    },
    "v2.UpdateApp" => {
            "app_id" => "UUID",
            "body" => "UpdateAppRequest",
    },
    "v2.UnpublishApp" => {
            "app_id" => "UUID",
    },
    "v2.PublishApp" => {
            "app_id" => "UUID",
    },
    "v2.UpdateAppFavorite" => {
            "app_id" => "UUID",
            "body" => "UpdateAppFavoriteRequest",
    },
    "v2.UpdateProtectionLevel" => {
            "app_id" => "UUID",
            "body" => "UpdateAppProtectionLevelRequest",
    },
    "v2.CreatePublishRequest" => {
            "app_id" => "UUID",
            "body" => "CreatePublishRequestRequest",
    },
    "v2.RevertApp" => {
            "app_id" => "UUID",
            "version" => "String",
    },
    "v2.UpdateAppSelfService" => {
            "app_id" => "UUID",
            "body" => "UpdateAppSelfServiceRequest",
    },
    "v2.UpdateAppTags" => {
            "app_id" => "UUID",
            "body" => "UpdateAppTagsRequest",
    },
    "v2.UpdateAppVersionName" => {
            "app_id" => "UUID",
            "version" => "String",
            "body" => "UpdateAppVersionNameRequest",
    },
    "v2.ListAppVersions" => {
            "app_id" => "UUID",
            "limit" => "Integer",
            "page" => "Integer",
    },
    "v2.GetBlueprint" => {
            "blueprint_id" => "UUID",
    },
    "v2.ListBlueprints" => {
            "limit" => "Integer",
            "page" => "Integer",
    },
    "v2.GetBlueprintsByIntegrationId" => {
            "integration_id" => "String",
    },
    "v2.GetBlueprintsBySlugs" => {
            "slugs" => "String",
    },
    "v2.ListAuditLogs" => {
            "filter_query" => "String",
            "filter_from" => "Time",
            "filter_to" => "Time",
            "sort" => "AuditLogsSort",
            "page_cursor" => "String",
            "page_limit" => "Integer",
    },
    "v2.SearchAuditLogs" => {
            "body" => "AuditLogsSearchEventsRequest",
    },
    "v2.ListAuthNMappings" => {
            "page_size" => "Integer",
            "page_number" => "Integer",
            "sort" => "AuthNMappingsSort",
            "filter" => "String",
            "resource_type" => "AuthNMappingResourceType",
    },
    "v2.CreateAuthNMapping" => {
            "body" => "AuthNMappingCreateRequest",
    },
    "v2.DeleteAuthNMapping" => {
            "authn_mapping_id" => "String",
    },
    "v2.GetAuthNMapping" => {
            "authn_mapping_id" => "String",
    },
    "v2.UpdateAuthNMapping" => {
            "authn_mapping_id" => "String",
            "body" => "AuthNMappingUpdateRequest",
    },
    "v2.ListInvestigations" => {
            "page_offset" => "Integer",
            "page_limit" => "Integer",
            "filter_monitor_id" => "Integer",
    },
    "v2.TriggerInvestigation" => {
            "body" => "TriggerInvestigationRequest",
    },
    "v2.GetInvestigation" => {
            "id" => "String",
    },
    "v2.CreateAiGatewayBudget" => {
            "body" => "AiGatewayBudgetCreateRequest",
    },
    "v2.DeleteAiGatewayBudget" => {
            "id" => "UUID",
    },
    "v2.GetAiGatewayBudget" => {
            "id" => "UUID",
    },
    "v2.UpdateAiGatewayBudget" => {
            "id" => "UUID",
            "body" => "AiGatewayBudgetUpdateRequest",
    },
    "v2.GetAiGatewayBudgetCurrentPeriod" => {
            "id" => "UUID",
    },
    "v2.ListAiGatewayBudgetInstances" => {
            "id" => "UUID",
            "window" => "Time",
            "split_dim" => "Array<String>",
            "sort" => "AiGatewayBudgetInstanceSort",
            "limit" => "Integer",
            "offset" => "Integer",
    },
    "v2.OverrideAiGatewayBudgetInstanceCapacity" => {
            "id" => "UUID",
            "body" => "AiGatewayBudgetInstanceCapacityOverrideRequest",
    },
    "v2.ListAiGatewayBudgetInstanceDimensions" => {
            "id" => "UUID",
            "window" => "Time",
            "split_dim" => "Array<String>",
            "dim" => "Array<String>",
            "query" => "String",
            "value" => "Array<String>",
            "limit" => "Integer",
    },
    "v2.ResetAiGatewayBudgetInstanceSpend" => {
            "id" => "UUID",
            "body" => "AiGatewayBudgetInstanceResetRequest",
    },
    "v2.GetAiGatewayBudgetInstancesSummary" => {
            "id" => "UUID",
            "window" => "Time",
            "split_dim" => "Array<String>",
    },
    "v2.CreateAiGatewayDataCaptureOverride" => {
            "body" => "AiGatewayCaptureCreateRequest",
    },
    "v2.DeleteAiGatewayDataCaptureOverride" => {
            "id" => "UUID",
            "body" => "AiGatewayCaptureDeleteRequest",
    },
    "v2.UpdateAiGatewayDataCaptureOverride" => {
            "id" => "UUID",
            "body" => "AiGatewayCaptureUpdateRequest",
    },
    "v2.UpdateAiGatewayGovernance" => {
            "body" => "AiGatewayGovernanceReplaceRequest",
    },
    "v2.CreateAiGatewayModelGroup" => {
            "body" => "AiGatewayModelGroupCreateRequest",
    },
    "v2.DeleteAiGatewayModelGroup" => {
            "id" => "String",
    },
    "v2.GetAiGatewayModelGroup" => {
            "id" => "String",
    },
    "v2.UpdateAiGatewayModelGroup" => {
            "id" => "String",
            "body" => "AiGatewayModelGroupUpdateRequest",
    },
    "v2.ListAiGatewayPolicies" => {
            "user_id" => "UUID",
    },
    "v2.UpsertAiGatewayPolicy" => {
            "user_id" => "UUID",
            "body" => "AiGatewayPolicyRequest",
    },
    "v2.DeleteAiGatewayPolicy" => {
            "inbound" => "String",
            "user_id" => "UUID",
    },
    "v2.GetAiGatewayPolicy" => {
            "inbound" => "String",
            "user_id" => "UUID",
    },
    "v2.ListAiGatewayProviderModels" => {
            "integration_type" => "String",
            "integration_account_id" => "String",
            "project_id" => "String",
            "location" => "String",
            "bedrock_region" => "String",
            "foundry_resource_id" => "String",
    },
    "v2.CreateAiGatewayProvider" => {
            "body" => "AiGatewayProviderCreateRequest",
    },
    "v2.DeleteAiGatewayProvider" => {
            "id" => "Integer",
            "force" => "Boolean",
    },
    "v2.GetAiGatewayProvider" => {
            "id" => "Integer",
    },
    "v2.UpdateAiGatewayProvider" => {
            "id" => "Integer",
            "body" => "AiGatewayProviderUpdateRequest",
    },
    "v2.ConfirmAIGatewayProviderDeletion" => {
            "id" => "Integer",
            "version" => "String",
    },
    "v2.PreviewAIGatewayProviderDeletion" => {
            "id" => "Integer",
    },
    "v2.DeleteAIGatewayModelByCanonical" => {
            "provider_id" => "Integer",
            "canonical" => "String",
    },
    "v2.UpdateAIGatewayModelByCanonical" => {
            "provider_id" => "Integer",
            "canonical" => "String",
            "body" => "AiGatewayModelUpdateRequest",
    },
    "v2.DeleteAIGatewayModelPricingByCanonical" => {
            "provider_id" => "Integer",
            "canonical" => "String",
    },
    "v2.GetAIGatewayModelPricingByCanonical" => {
            "provider_id" => "Integer",
            "canonical" => "String",
    },
    "v2.UpdateAIGatewayModelPricingByCanonical" => {
            "provider_id" => "Integer",
            "canonical" => "String",
            "body" => "AiGatewayModelPricingRequest",
    },
    "v2.ListAiGatewayModels" => {
            "provider_id" => "Integer",
    },
    "v2.CreateAiGatewayModel" => {
            "provider_id" => "Integer",
            "body" => "AiGatewayModelCreateRequest",
    },
    "v2.BulkCreateAiGatewayModels" => {
            "provider_id" => "Integer",
            "body" => "AiGatewayModelsBulkCreateRequest",
    },
    "v2.DeleteAiGatewayModel" => {
            "provider_id" => "Integer",
            "canonical" => "String",
    },
    "v2.UpdateAiGatewayModel" => {
            "provider_id" => "Integer",
            "canonical" => "String",
            "body" => "AiGatewayModelUpdateRequest",
    },
    "v2.DeleteAiGatewayModelPricing" => {
            "provider_id" => "Integer",
            "canonical" => "String",
    },
    "v2.GetAiGatewayModelPricing" => {
            "provider_id" => "Integer",
            "canonical" => "String",
    },
    "v2.UpdateAiGatewayModelPricing" => {
            "provider_id" => "Integer",
            "canonical" => "String",
            "body" => "AiGatewayModelPricingRequest",
    },
    "v2.CreateAiGatewayRateLimit" => {
            "body" => "AiGatewayRateLimitCreateRequest",
    },
    "v2.DeleteAiGatewayRateLimit" => {
            "id" => "UUID",
    },
    "v2.GetAiGatewayRateLimit" => {
            "id" => "UUID",
    },
    "v2.UpdateAiGatewayRateLimit" => {
            "id" => "UUID",
            "body" => "AiGatewayRateLimitUpdateRequest",
    },
    "v2.ListAiGatewayRateLimitInstances" => {
            "id" => "UUID",
            "split_dim" => "Array<String>",
            "sort" => "AiGatewayRateLimitInstanceSort",
            "limit" => "Integer",
            "offset" => "Integer",
    },
    "v2.GetAiGatewayRateLimitInstancesSummary" => {
            "id" => "UUID",
            "split_dim" => "Array<String>",
    },
    "v2.DeleteAiGatewayRoutingRule" => {
            "slug" => "String",
            "force" => "Boolean",
    },
    "v2.CreateAiGatewayRoutingRule" => {
            "body" => "AiGatewayRoutingRuleCreateRequest",
    },
    "v2.UpdateAiGatewayRoutingRule" => {
            "slug" => "String",
            "body" => "AiGatewayRoutingRuleReplaceRequest",
    },
    "v2.ConfirmAIGatewayRoutingRuleDeletion" => {
            "slug" => "String",
            "version" => "String",
    },
    "v2.PreviewAIGatewayRoutingRuleDeletion" => {
            "slug" => "String",
    },
    "v2.GetAiGatewayRoutingRule" => {
            "slug" => "String",
    },
    "v2.SearchCases" => {
            "page_size" => "Integer",
            "page_number" => "Integer",
            "sort_field" => "CaseSortableField",
            "filter" => "String",
            "sort_asc" => "Boolean",
    },
    "v2.CreateCase" => {
            "body" => "CaseCreateRequest",
    },
    "v2.AggregateCases" => {
            "from" => "Integer",
            "to" => "Integer",
            "body" => "CaseAggregateRequest",
    },
    "v2.BulkUpdateCases" => {
            "body" => "CaseBulkUpdateRequest",
    },
    "v2.CountCases" => {
            "query_filter" => "String",
            "group_bys" => "String",
            "limit" => "Integer",
    },
    "v2.ListCaseLinks" => {
            "entity_type" => "String",
            "entity_id" => "String",
            "relationship" => "String",
    },
    "v2.CreateCaseLink" => {
            "body" => "CaseLinkCreateRequest",
    },
    "v2.DeleteCaseLink" => {
            "link_id" => "String",
    },
    "v2.CreateProject" => {
            "body" => "ProjectCreateRequest",
    },
    "v2.DeleteProject" => {
            "project_id" => "String",
    },
    "v2.GetProject" => {
            "project_id" => "String",
    },
    "v2.UpdateProject" => {
            "project_id" => "String",
            "body" => "ProjectUpdateRequest",
    },
    "v2.UnfavoriteCaseProject" => {
            "project_id" => "String",
    },
    "v2.FavoriteCaseProject" => {
            "project_id" => "String",
    },
    "v2.GetProjectNotificationRules" => {
            "project_id" => "String",
    },
    "v2.CreateProjectNotificationRule" => {
            "project_id" => "String",
            "body" => "CaseNotificationRuleCreateRequest",
    },
    "v2.DeleteProjectNotificationRule" => {
            "project_id" => "String",
            "notification_rule_id" => "String",
    },
    "v2.UpdateProjectNotificationRule" => {
            "project_id" => "String",
            "notification_rule_id" => "String",
            "body" => "CaseNotificationRuleUpdateRequest",
    },
    "v2.ListCaseAutomationRules" => {
            "project_id" => "String",
    },
    "v2.CreateCaseAutomationRule" => {
            "project_id" => "String",
            "body" => "AutomationRuleCreateRequest",
    },
    "v2.DeleteCaseAutomationRule" => {
            "project_id" => "String",
            "rule_id" => "String",
    },
    "v2.GetCaseAutomationRule" => {
            "project_id" => "String",
            "rule_id" => "String",
    },
    "v2.UpdateCaseAutomationRule" => {
            "project_id" => "String",
            "rule_id" => "String",
            "body" => "AutomationRuleUpdateRequest",
    },
    "v2.DisableCaseAutomationRule" => {
            "project_id" => "String",
            "rule_id" => "String",
    },
    "v2.EnableCaseAutomationRule" => {
            "project_id" => "String",
            "rule_id" => "String",
    },
    "v2.ListCaseViews" => {
            "project_id" => "String",
    },
    "v2.CreateCaseView" => {
            "body" => "CaseViewCreateRequest",
    },
    "v2.DeleteCaseView" => {
            "view_id" => "String",
    },
    "v2.GetCaseView" => {
            "view_id" => "String",
    },
    "v2.UpdateCaseView" => {
            "view_id" => "String",
            "body" => "CaseViewUpdateRequest",
    },
    "v2.GetCase" => {
            "case_id" => "String",
    },
    "v2.ArchiveCase" => {
            "case_id" => "String",
            "body" => "CaseEmptyRequest",
    },
    "v2.AssignCase" => {
            "case_id" => "String",
            "body" => "CaseAssignRequest",
    },
    "v2.UpdateAttributes" => {
            "case_id" => "String",
            "body" => "CaseUpdateAttributesRequest",
    },
    "v2.CommentCase" => {
            "case_id" => "String",
            "body" => "CaseCommentRequest",
    },
    "v2.DeleteCaseComment" => {
            "case_id" => "String",
            "cell_id" => "String",
    },
    "v2.UpdateCaseComment" => {
            "case_id" => "String",
            "cell_id" => "String",
            "body" => "CaseUpdateCommentRequest",
    },
    "v2.DeleteCaseCustomAttribute" => {
            "case_id" => "String",
            "custom_attribute_key" => "String",
    },
    "v2.UpdateCaseCustomAttribute" => {
            "case_id" => "String",
            "custom_attribute_key" => "String",
            "body" => "CaseUpdateCustomAttributeRequest",
    },
    "v2.UpdateCaseDescription" => {
            "case_id" => "String",
            "body" => "CaseUpdateDescriptionRequest",
    },
    "v2.UpdateCaseDueDate" => {
            "case_id" => "String",
            "body" => "CaseUpdateDueDateRequest",
    },
    "v2.RemoveCaseInsights" => {
            "case_id" => "String",
            "body" => "CaseInsightsRequest",
    },
    "v2.AddCaseInsights" => {
            "case_id" => "String",
            "body" => "CaseInsightsRequest",
    },
    "v2.UpdatePriority" => {
            "case_id" => "String",
            "body" => "CaseUpdatePriorityRequest",
    },
    "v2.LinkIncident" => {
            "case_id" => "String",
            "body" => "RelationshipToIncidentRequest",
    },
    "v2.UnlinkJiraIssue" => {
            "case_id" => "String",
    },
    "v2.LinkJiraIssueToCase" => {
            "case_id" => "String",
            "body" => "JiraIssueLinkRequest",
    },
    "v2.CreateCaseJiraIssue" => {
            "case_id" => "String",
            "body" => "JiraIssueCreateRequest",
    },
    "v2.CreateCaseNotebook" => {
            "case_id" => "String",
            "body" => "CaseInvestigationNotebookCreateRequest",
    },
    "v2.MoveCaseToProject" => {
            "case_id" => "String",
            "body" => "ProjectRelationship",
    },
    "v2.CreateCaseServiceNowTicket" => {
            "case_id" => "String",
            "body" => "ServiceNowTicketCreateRequest",
    },
    "v2.UpdateCaseResolvedReason" => {
            "case_id" => "String",
            "body" => "CaseUpdateResolvedReasonRequest",
    },
    "v2.UpdateStatus" => {
            "case_id" => "String",
            "body" => "CaseUpdateStatusRequest",
    },
    "v2.ListCaseTimeline" => {
            "case_id" => "String",
            "page_size" => "Integer",
            "page_number" => "Integer",
            "sort_ascending" => "Boolean",
            "parent_cell_id" => "String",
    },
    "v2.UpdateCaseTitle" => {
            "case_id" => "String",
            "body" => "CaseUpdateTitleRequest",
    },
    "v2.UnarchiveCase" => {
            "case_id" => "String",
            "body" => "CaseEmptyRequest",
    },
    "v2.UnassignCase" => {
            "case_id" => "String",
            "body" => "CaseEmptyRequest",
    },
    "v2.ListCaseWatchers" => {
            "case_id" => "String",
    },
    "v2.UnwatchCase" => {
            "case_id" => "String",
            "user_uuid" => "String",
    },
    "v2.WatchCase" => {
            "case_id" => "String",
            "user_uuid" => "String",
    },
    "v2.CreateMaintenanceWindow" => {
            "body" => "MaintenanceWindowCreateRequest",
    },
    "v2.DeleteMaintenanceWindow" => {
            "maintenance_window_id" => "String",
    },
    "v2.UpdateMaintenanceWindow" => {
            "maintenance_window_id" => "String",
            "body" => "MaintenanceWindowUpdateRequest",
    },
    "v2.CreateCaseType" => {
            "body" => "CaseTypeCreateRequest",
    },
    "v2.DeleteCaseType" => {
            "case_type_id" => "String",
    },
    "v2.UpdateCaseType" => {
            "case_type_id" => "String",
            "body" => "CaseTypeUpdateRequest",
    },
    "v2.GetAllCustomAttributeConfigsByCaseType" => {
            "case_type_id" => "String",
    },
    "v2.CreateCustomAttributeConfig" => {
            "case_type_id" => "String",
            "body" => "CustomAttributeConfigCreateRequest",
    },
    "v2.DeleteCustomAttributeConfig" => {
            "case_type_id" => "String",
            "custom_attribute_id" => "String",
    },
    "v2.UpdateCustomAttributeConfig" => {
            "case_type_id" => "String",
            "custom_attribute_id" => "String",
            "body" => "CustomAttributeConfigUpdateRequest",
    },
    "v2.ListCatalogEntity" => {
            "page_offset" => "Integer",
            "page_limit" => "Integer",
            "filter_id" => "String",
            "filter_ref" => "String",
            "filter_name" => "String",
            "filter_kind" => "String",
            "filter_owner" => "String",
            "filter_relation_type" => "RelationType",
            "filter_exclude_snapshot" => "String",
            "include" => "IncludeType",
            "include_discovered" => "Boolean",
    },
    "v2.UpsertCatalogEntity" => {
            "body" => "UpsertCatalogEntityRequest",
    },
    "v2.DeleteCatalogEntity" => {
            "entity_id" => "String",
    },
    "v2.ListCatalogKind" => {
            "page_offset" => "Integer",
            "page_limit" => "Integer",
            "filter_id" => "String",
            "filter_name" => "String",
    },
    "v2.UpsertCatalogKind" => {
            "body" => "UpsertCatalogKindRequest",
    },
    "v2.DeleteCatalogKind" => {
            "kind_id" => "String",
    },
    "v2.ListCatalogRelation" => {
            "page_offset" => "Integer",
            "page_limit" => "Integer",
            "filter_type" => "RelationType",
            "filter_from_ref" => "String",
            "filter_to_ref" => "String",
            "include" => "RelationIncludeType",
            "include_discovered" => "Boolean",
    },
    "v2.UpdateCIAppGitHubAccount" => {
            "body" => "CIAppGitHubAccountUpdateRequest",
    },
    "v2.CreateCIAppPipelineEvent" => {
            "body" => "CIAppCreatePipelineEventRequest",
    },
    "v2.AggregateCIAppPipelineEvents" => {
            "body" => "CIAppPipelinesAggregateRequest",
    },
    "v2.ListCIAppPipelineEvents" => {
            "filter_query" => "String",
            "filter_from" => "Time",
            "filter_to" => "Time",
            "sort" => "CIAppSort",
            "page_cursor" => "String",
            "page_limit" => "Integer",
    },
    "v2.SearchCIAppPipelineEvents" => {
            "body" => "CIAppPipelineEventsRequest",
    },
    "v2.UpdateFlakyTestsManagementPolicies" => {
            "body" => "TestOptimizationFlakyTestsManagementPoliciesUpdateRequest",
    },
    "v2.GetFlakyTestsManagementPolicies" => {
            "body" => "TestOptimizationFlakyTestsManagementPoliciesGetRequest",
    },
    "v2.DeleteTestOptimizationServiceSettings" => {
            "body" => "TestOptimizationDeleteServiceSettingsRequest",
    },
    "v2.UpdateTestOptimizationServiceSettings" => {
            "body" => "TestOptimizationUpdateServiceSettingsRequest",
    },
    "v2.GetTestOptimizationServiceSettings" => {
            "body" => "TestOptimizationGetServiceSettingsRequest",
    },
    "v2.UpdateFlakyTests" => {
            "body" => "UpdateFlakyTestsRequest",
    },
    "v2.SearchFlakyTests" => {
            "body" => "FlakyTestsSearchRequest",
    },
    "v2.AggregateCIAppTestEvents" => {
            "body" => "CIAppTestsAggregateRequest",
    },
    "v2.ListCIAppTestEvents" => {
            "filter_query" => "String",
            "filter_from" => "Time",
            "filter_to" => "Time",
            "sort" => "CIAppSort",
            "page_cursor" => "String",
            "page_limit" => "Integer",
    },
    "v2.SearchCIAppTestEvents" => {
            "body" => "CIAppTestEventsRequest",
    },
    "v2.SubmitCILog" => {
            "content_encoding" => "CILogContentEncoding",
            "body" => "Array<CILogItem>",
    },
    "v2.ListCloudIntegrationAccounts" => {
            "integration" => "String",
    },
    "v2.CreateCloudIntegrationAccount" => {
            "integration" => "String",
            "body" => "CloudIntegrationAccountCreateRequest",
    },
    "v2.DeleteCloudIntegrationAccount" => {
            "integration" => "String",
            "account_id" => "String",
    },
    "v2.GetCloudIntegrationAccount" => {
            "integration" => "String",
            "account_id" => "String",
    },
    "v2.UpdateCloudIntegrationAccount" => {
            "integration" => "String",
            "account_id" => "String",
            "body" => "CloudIntegrationAccountUpdateRequest",
    },
    "v2.GetCloudIntegrationAccountSchema" => {
            "integration" => "String",
    },
    "v2.CreateCustomFramework" => {
            "body" => "CreateCustomFrameworkRequest",
    },
    "v2.DeleteCustomFramework" => {
            "handle" => "String",
            "version" => "String",
    },
    "v2.GetCustomFramework" => {
            "handle" => "String",
            "version" => "String",
    },
    "v2.UpdateCustomFramework" => {
            "handle" => "String",
            "version" => "String",
            "body" => "UpdateCustomFrameworkRequest",
    },
    "v2.GetResourceEvaluationFilters" => {
            "cloud_provider" => "String",
            "account_id" => "String",
            "skip_cache" => "Boolean",
    },
    "v2.UpdateResourceEvaluationFilters" => {
            "body" => "UpdateResourceEvaluationFiltersRequest",
    },
    "v2.ListFindings" => {
            "page_limit" => "Integer",
            "snapshot_timestamp" => "Integer",
            "page_cursor" => "String",
            "filter_tags" => "String",
            "filter_evaluation_changed_at" => "String",
            "filter_muted" => "Boolean",
            "filter_rule_id" => "String",
            "filter_rule_name" => "String",
            "filter_resource_type" => "String",
            "filter_resource_id" => "String",
            "filter_discovery_timestamp" => "String",
            "filter_evaluation" => "FindingEvaluation",
            "filter_status" => "FindingStatus",
            "filter_vulnerability_type" => "Array<FindingVulnerabilityType>",
            "detailed_findings" => "Boolean",
    },
    "v2.GetFinding" => {
            "finding_id" => "String",
            "snapshot_timestamp" => "Integer",
    },
    "v2.ListSecurityFindings" => {
            "filter_query" => "String",
            "page_cursor" => "String",
            "page_limit" => "Integer",
            "sort" => "SecurityFindingsSort",
    },
    "v2.UpdateFindingsAssignee" => {
            "body" => "AssigneeRequest",
    },
    "v2.GetSecurityFindingsAutomationDefaultInboxRule" => {
            "rule_id" => "String",
    },
    "v2.DisableSecurityFindingsAutomationDefaultInboxRule" => {
            "rule_id" => "String",
    },
    "v2.EnableSecurityFindingsAutomationDefaultInboxRule" => {
            "rule_id" => "String",
    },
    "v2.ListSecurityFindingsAutomationDueDateRules" => {
            "page_size" => "Integer",
            "page_number" => "Integer",
    },
    "v2.CreateSecurityFindingsAutomationDueDateRule" => {
            "body" => "DueDateRuleCreateRequest",
    },
    "v2.ReorderSecurityFindingsAutomationDueDateRules" => {
            "body" => "DueDateRuleReorderRequest",
    },
    "v2.DeleteSecurityFindingsAutomationDueDateRule" => {
            "rule_id" => "UUID",
    },
    "v2.GetSecurityFindingsAutomationDueDateRule" => {
            "rule_id" => "UUID",
    },
    "v2.UpdateSecurityFindingsAutomationDueDateRule" => {
            "rule_id" => "UUID",
            "body" => "DueDateRuleUpdateRequest",
    },
    "v2.ListSecurityFindingsAutomationInboxRules" => {
            "page_size" => "Integer",
            "page_number" => "Integer",
    },
    "v2.CreateSecurityFindingsAutomationInboxRule" => {
            "body" => "InboxRuleCreateRequest",
    },
    "v2.ReorderSecurityFindingsAutomationInboxRules" => {
            "body" => "InboxRuleReorderRequest",
    },
    "v2.DeleteSecurityFindingsAutomationInboxRule" => {
            "rule_id" => "UUID",
    },
    "v2.GetSecurityFindingsAutomationInboxRule" => {
            "rule_id" => "UUID",
    },
    "v2.UpdateSecurityFindingsAutomationInboxRule" => {
            "rule_id" => "UUID",
            "body" => "InboxRuleUpdateRequest",
    },
    "v2.ListSecurityFindingsAutomationMuteRules" => {
            "page_size" => "Integer",
            "page_number" => "Integer",
    },
    "v2.CreateSecurityFindingsAutomationMuteRule" => {
            "body" => "MuteRuleCreateRequest",
    },
    "v2.ReorderSecurityFindingsAutomationMuteRules" => {
            "body" => "MuteRuleReorderRequest",
    },
    "v2.DeleteSecurityFindingsAutomationMuteRule" => {
            "rule_id" => "UUID",
    },
    "v2.GetSecurityFindingsAutomationMuteRule" => {
            "rule_id" => "UUID",
    },
    "v2.UpdateSecurityFindingsAutomationMuteRule" => {
            "rule_id" => "UUID",
            "body" => "MuteRuleUpdateRequest",
    },
    "v2.ListSecurityFindingsAutomationSeverityModifierRules" => {
            "page_size" => "Integer",
            "page_number" => "Integer",
    },
    "v2.CreateSecurityFindingsAutomationSeverityModifierRule" => {
            "body" => "SeverityModifierRuleCreateRequest",
    },
    "v2.ReorderSecurityFindingsAutomationSeverityModifierRules" => {
            "body" => "SeverityModifierRuleReorderRequest",
    },
    "v2.DeleteSecurityFindingsAutomationSeverityModifierRule" => {
            "rule_id" => "UUID",
    },
    "v2.GetSecurityFindingsAutomationSeverityModifierRule" => {
            "rule_id" => "UUID",
    },
    "v2.UpdateSecurityFindingsAutomationSeverityModifierRule" => {
            "rule_id" => "UUID",
            "body" => "SeverityModifierRuleUpdateRequest",
    },
    "v2.ListSecurityFindingsAutomationTicketCreationRules" => {
            "page_size" => "Integer",
            "page_number" => "Integer",
    },
    "v2.CreateSecurityFindingsAutomationTicketCreationRule" => {
            "body" => "TicketCreationRuleCreateRequest",
    },
    "v2.ReorderSecurityFindingsAutomationTicketCreationRules" => {
            "body" => "TicketCreationRuleReorderRequest",
    },
    "v2.DeleteSecurityFindingsAutomationTicketCreationRule" => {
            "rule_id" => "UUID",
    },
    "v2.GetSecurityFindingsAutomationTicketCreationRule" => {
            "rule_id" => "UUID",
    },
    "v2.UpdateSecurityFindingsAutomationTicketCreationRule" => {
            "rule_id" => "UUID",
            "body" => "TicketCreationRuleUpdateRequest",
    },
    "v2.DetachCase" => {
            "body" => "DetachCaseRequest",
    },
    "v2.CreateCases" => {
            "body" => "CreateCaseRequestArray",
    },
    "v2.AttachCase" => {
            "case_id" => "String",
            "body" => "AttachCaseRequest",
    },
    "v2.AttachJiraIssue" => {
            "body" => "AttachJiraIssueRequest",
    },
    "v2.CreateJiraIssues" => {
            "body" => "CreateJiraIssueRequestArray",
    },
    "v2.AttachLinearIssue" => {
            "body" => "AttachLinearIssueRequest",
    },
    "v2.CreateLinearIssues" => {
            "body" => "CreateLinearIssueRequestArray",
    },
    "v2.MuteSecurityFindings" => {
            "body" => "MuteFindingsRequest",
    },
    "v2.ListSecurityFindingsNotificationRules" => {
            "page_size" => "Integer",
            "page_number" => "Integer",
    },
    "v2.CreateSecurityFindingsNotificationRule" => {
            "body" => "CreateFindingNotificationRuleRequest",
    },
    "v2.SendSecurityFindingsNotificationPreview" => {
            "body" => "PreviewFindingNotificationRuleRequest",
    },
    "v2.DeleteSecurityFindingsNotificationRule" => {
            "notification_rule_id" => "String",
    },
    "v2.GetSecurityFindingsNotificationRule" => {
            "notification_rule_id" => "String",
    },
    "v2.UpdateSecurityFindingsNotificationRule" => {
            "notification_rule_id" => "String",
            "body" => "UpdateFindingNotificationRuleRequest",
    },
    "v2.SearchSecurityFindings" => {
            "body" => "SecurityFindingsSearchRequest",
    },
    "v2.AttachServiceNowTicket" => {
            "body" => "AttachServiceNowTicketRequest",
    },
    "v2.CreateServiceNowTickets" => {
            "body" => "CreateServiceNowTicketRequestArray",
    },
    "v2.UpdateFindingsSeverity" => {
            "body" => "SeverityOverrideRequest",
    },
    "v2.SearchRemediationGroups" => {
            "filter_finding_type" => "Array<RemediationGroupFindingType>",
            "filter_query" => "String",
            "filter_status" => "Array<RemediationGroupStatus>",
            "filter_assignee_id" => "Array<String>",
            "sort" => "String",
            "page_size" => "Integer",
            "page_number" => "Integer",
            "include" => "RemediationGroupInclude",
    },
    "v2.GetRemediationGroup" => {
            "remediation_group_id" => "String",
    },
    "v2.ListAssetsSBOMs" => {
            "page_token" => "String",
            "page_number" => "Integer",
            "filter_asset_type" => "AssetType",
            "filter_asset_name" => "String",
            "filter_package_name" => "String",
            "filter_package_version" => "String",
            "filter_license_name" => "String",
            "filter_license_type" => "SBOMComponentLicenseType",
    },
    "v2.GetSBOM" => {
            "asset_type" => "AssetType",
            "filter_asset_name" => "String",
            "filter_repo_digest" => "String",
            "ext_format" => "SBOMFormat",
    },
    "v2.ListScannedAssetsMetadata" => {
            "page_token" => "String",
            "page_number" => "Integer",
            "filter_asset_type" => "CloudAssetType",
            "filter_asset_name" => "String",
            "filter_last_success_origin" => "String",
            "filter_last_success_env" => "String",
    },
    "v2.ListIndicatorsOfCompromise" => {
            "limit" => "Integer",
            "offset" => "Integer",
            "query" => "String",
            "sort_column" => "String",
            "sort_order" => "String",
            "ocsf" => "Boolean",
            "worked_by" => "String",
            "triage_state" => "IoCTriageState",
    },
    "v2.GetIndicatorOfCompromise" => {
            "indicator" => "String",
            "ocsf" => "Boolean",
            "include_triage_history" => "Boolean",
            "triage_history_limit" => "Integer",
            "triage_history_offset" => "Integer",
    },
    "v2.CreateIoCTriageState" => {
            "body" => "IoCTriageWriteRequest",
    },
    "v2.CreateSignalNotificationRule" => {
            "body" => "CreateNotificationRuleParameters",
    },
    "v2.DeleteSignalNotificationRule" => {
            "id" => "String",
    },
    "v2.GetSignalNotificationRule" => {
            "id" => "String",
    },
    "v2.PatchSignalNotificationRule" => {
            "id" => "String",
            "body" => "PatchNotificationRuleParameters",
    },
    "v2.ListVulnerabilities" => {
            "page_token" => "String",
            "page_number" => "Integer",
            "filter_type" => "VulnerabilityType",
            "filter_cvss_base_score_op" => "Float",
            "filter_cvss_base_severity" => "VulnerabilitySeverity",
            "filter_cvss_base_vector" => "String",
            "filter_cvss_datadog_score_op" => "Float",
            "filter_cvss_datadog_severity" => "VulnerabilitySeverity",
            "filter_cvss_datadog_vector" => "String",
            "filter_status" => "VulnerabilityStatus",
            "filter_tool" => "VulnerabilityTool",
            "filter_library_name" => "String",
            "filter_library_version" => "String",
            "filter_advisory_id" => "String",
            "filter_risks_exploitation_probability" => "Boolean",
            "filter_risks_poc_exploit_available" => "Boolean",
            "filter_risks_exploit_available" => "Boolean",
            "filter_risks_epss_score_op" => "Float",
            "filter_risks_epss_severity" => "VulnerabilitySeverity",
            "filter_language" => "String",
            "filter_ecosystem" => "VulnerabilityEcosystem",
            "filter_code_location_location" => "String",
            "filter_code_location_file_path" => "String",
            "filter_code_location_method" => "String",
            "filter_fix_available" => "Boolean",
            "filter_repo_digests" => "String",
            "filter_origin" => "String",
            "filter_running_kernel" => "Boolean",
            "filter_asset_name" => "String",
            "filter_asset_type" => "AssetType",
            "filter_asset_version_first" => "String",
            "filter_asset_version_last" => "String",
            "filter_asset_repository_url" => "String",
            "filter_asset_risks_in_production" => "Boolean",
            "filter_asset_risks_under_attack" => "Boolean",
            "filter_asset_risks_is_publicly_accessible" => "Boolean",
            "filter_asset_risks_has_privileged_access" => "Boolean",
            "filter_asset_risks_has_access_to_sensitive_data" => "Boolean",
            "filter_asset_environments" => "String",
            "filter_asset_teams" => "String",
            "filter_asset_arch" => "String",
            "filter_asset_operating_system_name" => "String",
            "filter_asset_operating_system_version" => "String",
    },
    "v2.ImportSecurityVulnerabilities" => {
            "body" => "CycloneDXBom",
    },
    "v2.CreateVulnerabilityNotificationRule" => {
            "body" => "CreateNotificationRuleParameters",
    },
    "v2.DeleteVulnerabilityNotificationRule" => {
            "id" => "String",
    },
    "v2.GetVulnerabilityNotificationRule" => {
            "id" => "String",
    },
    "v2.PatchVulnerabilityNotificationRule" => {
            "id" => "String",
            "body" => "PatchNotificationRuleParameters",
    },
    "v2.ListVulnerableAssets" => {
            "page_token" => "String",
            "page_number" => "Integer",
            "filter_name" => "String",
            "filter_type" => "AssetType",
            "filter_version_first" => "String",
            "filter_version_last" => "String",
            "filter_repository_url" => "String",
            "filter_risks_in_production" => "Boolean",
            "filter_risks_under_attack" => "Boolean",
            "filter_risks_is_publicly_accessible" => "Boolean",
            "filter_risks_has_privileged_access" => "Boolean",
            "filter_risks_has_access_to_sensitive_data" => "Boolean",
            "filter_environments" => "String",
            "filter_teams" => "String",
            "filter_arch" => "String",
            "filter_operating_system_name" => "String",
            "filter_operating_system_version" => "String",
    },
    "v2.ListSecurityMonitoringBatchMigrations" => {
            "page_size" => "Integer",
            "page_number" => "Integer",
            "filter_query" => "String",
    },
    "v2.CreateSecurityMonitoringBatchMigration" => {
            "body" => "SecurityMonitoringBatchMigrationCreateRequest",
    },
    "v2.DeleteSecurityMonitoringBatchMigration" => {
            "batch_id" => "UUID",
    },
    "v2.UpdateSecurityMonitoringBatchMigration" => {
            "batch_id" => "UUID",
            "body" => "SecurityMonitoringBatchMigrationUpdateRequest",
    },
    "v2.CancelSecurityMonitoringBatchMigration" => {
            "batch_id" => "UUID",
    },
    "v2.PublishSecurityMonitoringBatchMigration" => {
            "batch_id" => "UUID",
            "body" => "SecurityMonitoringBatchMigrationPublishRequest",
    },
    "v2.DeleteSecurityMonitoringBatchMigrationResources" => {
            "batch_id" => "UUID",
            "body" => "SecurityMonitoringBatchMigrationResourcesDeleteRequest",
    },
    "v2.ListSecurityMonitoringBatchMigrationResources" => {
            "batch_id" => "UUID",
            "page_size" => "Integer",
            "page_number" => "Integer",
            "filter_query" => "String",
    },
    "v2.CreateSecurityMonitoringBatchMigrationResources" => {
            "batch_id" => "UUID",
            "body" => "SecurityMonitoringBatchMigrationResourcesCreateRequest",
    },
    "v2.UpdateSecurityMonitoringBatchMigrationResource" => {
            "batch_id" => "UUID",
            "resource_id" => "UUID",
            "body" => "SecurityMonitoringBatchMigrationResourceUpdateRequest",
    },
    "v2.StartSecurityMonitoringBatchMigration" => {
            "batch_id" => "UUID",
    },
    "v2.CreateSecurityMonitoringCriticalAsset" => {
            "body" => "SecurityMonitoringCriticalAssetCreateRequest",
    },
    "v2.GetCriticalAssetsAffectingRule" => {
            "rule_id" => "String",
    },
    "v2.DeleteSecurityMonitoringCriticalAsset" => {
            "critical_asset_id" => "String",
    },
    "v2.GetSecurityMonitoringCriticalAsset" => {
            "critical_asset_id" => "String",
    },
    "v2.UpdateSecurityMonitoringCriticalAsset" => {
            "critical_asset_id" => "String",
            "body" => "SecurityMonitoringCriticalAssetUpdateRequest",
    },
    "v2.ListSecurityMonitoringIntegrationConfigs" => {
            "filter_integration_type" => "SecurityMonitoringIntegrationType",
    },
    "v2.CreateSecurityMonitoringIntegrationConfig" => {
            "body" => "SecurityMonitoringIntegrationConfigCreateRequest",
    },
    "v2.ValidateSecurityMonitoringIntegrationCredentials" => {
            "body" => "SecurityMonitoringIntegrationCredentialsValidateRequest",
    },
    "v2.DeleteSecurityMonitoringIntegrationConfig" => {
            "integration_config_id" => "String",
    },
    "v2.GetSecurityMonitoringIntegrationConfig" => {
            "integration_config_id" => "String",
    },
    "v2.UpdateSecurityMonitoringIntegrationConfig" => {
            "integration_config_id" => "String",
            "body" => "SecurityMonitoringIntegrationConfigUpdateRequest",
    },
    "v2.ValidateSecurityMonitoringIntegrationConfig" => {
            "integration_config_id" => "String",
    },
    "v2.ActivateIntegration" => {
            "integration_type" => "String",
            "body" => "SecurityMonitoringIntegrationActivateRequest",
    },
    "v2.DeactivateIntegration" => {
            "integration_type" => "String",
    },
    "v2.SendSecurityMonitoringNotificationPreview" => {
            "body" => "CreateNotificationRuleParameters",
    },
    "v2.CreateSecurityFilter" => {
            "body" => "SecurityFilterCreateRequest",
    },
    "v2.DeleteSecurityFilter" => {
            "security_filter_id" => "String",
    },
    "v2.GetSecurityFilter" => {
            "security_filter_id" => "String",
    },
    "v2.UpdateSecurityFilter" => {
            "security_filter_id" => "String",
            "body" => "SecurityFilterUpdateRequest",
    },
    "v2.ListSecurityMonitoringSuppressions" => {
            "query" => "String",
            "sort" => "SecurityMonitoringSuppressionSort",
            "page_size" => "Integer",
            "page_number" => "Integer",
    },
    "v2.CreateSecurityMonitoringSuppression" => {
            "body" => "SecurityMonitoringSuppressionCreateRequest",
    },
    "v2.GetSuppressionsAffectingFutureRule" => {
            "body" => "SecurityMonitoringRuleCreatePayload",
    },
    "v2.GetSuppressionsAffectingRule" => {
            "rule_id" => "String",
    },
    "v2.ValidateSecurityMonitoringSuppression" => {
            "body" => "SecurityMonitoringSuppressionCreateRequest",
    },
    "v2.DeleteSecurityMonitoringSuppression" => {
            "suppression_id" => "String",
    },
    "v2.GetSecurityMonitoringSuppression" => {
            "suppression_id" => "String",
    },
    "v2.UpdateSecurityMonitoringSuppression" => {
            "suppression_id" => "String",
            "body" => "SecurityMonitoringSuppressionUpdateRequest",
    },
    "v2.GetSuppressionVersionHistory" => {
            "suppression_id" => "String",
            "page_size" => "Integer",
            "page_number" => "Integer",
    },
    "v2.ActivateContentPack" => {
            "content_pack_id" => "String",
    },
    "v2.DeactivateContentPack" => {
            "content_pack_id" => "String",
    },
    "v2.ListSecurityMonitoringDatasets" => {
            "page_size" => "Integer",
            "page_number" => "Integer",
            "sort" => "String",
            "filter_query" => "String",
    },
    "v2.CreateSecurityMonitoringDataset" => {
            "body" => "SecurityMonitoringDatasetCreateRequest",
    },
    "v2.BatchGetSecurityMonitoringDatasetDependencies" => {
            "body" => "SecurityMonitoringDatasetDependenciesRequest",
    },
    "v2.DeleteSecurityMonitoringDataset" => {
            "dataset_id" => "String",
    },
    "v2.GetSecurityMonitoringDataset" => {
            "dataset_id" => "String",
    },
    "v2.UpdateSecurityMonitoringDataset" => {
            "dataset_id" => "String",
            "body" => "SecurityMonitoringDatasetUpdateRequest",
    },
    "v2.GetSecurityMonitoringDatasetByVersion" => {
            "dataset_id" => "String",
            "version" => "Integer",
    },
    "v2.GetSecurityMonitoringDatasetVersionHistory" => {
            "dataset_id" => "String",
            "page_size" => "Integer",
            "page_number" => "Integer",
    },
    "v2.GetEntityContext" => {
            "query" => "String",
            "entity_type" => "EntityContextEntityType",
            "from" => "String",
            "to" => "String",
            "as_of" => "String",
            "limit" => "Integer",
            "page_token" => "String",
    },
    "v2.GetEntityContextRecentlyUpdated" => {
            "query" => "String",
            "entity_type" => "EntityContextEntityType",
            "from" => "String",
            "to" => "String",
            "limit" => "Integer",
            "revisions" => "EntityContextRevisionsMode",
    },
    "v2.GetSingleEntityContext" => {
            "id" => "String",
            "entity_type" => "EntityContextEntityType",
            "from" => "String",
            "to" => "String",
            "as_of" => "String",
    },
    "v2.GetMatchingSignals" => {
            "event_id" => "String",
            "track" => "String",
    },
    "v2.ListSecurityMonitoringRules" => {
            "page_size" => "Integer",
            "page_number" => "Integer",
            "query" => "String",
            "sort" => "SecurityMonitoringRuleSort",
    },
    "v2.CreateSecurityMonitoringRule" => {
            "body" => "SecurityMonitoringRuleCreatePayload",
    },
    "v2.BulkDeleteSecurityMonitoringRules" => {
            "body" => "SecurityMonitoringRuleBulkDeletePayload",
    },
    "v2.BulkExportSecurityMonitoringRules" => {
            "body" => "SecurityMonitoringRuleBulkExportPayload",
    },
    "v2.ConvertSecurityMonitoringRuleFromJSONToTerraform" => {
            "body" => "SecurityMonitoringRuleConvertPayload",
    },
    "v2.BulkConvertExistingSecurityMonitoringRules" => {
            "body" => "SecurityMonitoringRuleConvertBulkPayload",
    },
    "v2.ListSecurityMonitoringRuleHealth" => {
            "status" => "SecurityMonitoringRuleHealthStatus",
    },
    "v2.BatchGetSecurityMonitoringRuleHealth" => {
            "body" => "SecurityMonitoringRuleHealthBatchGetRequest",
    },
    "v2.BatchRecordSecurityMonitoringRuleHygieneActions" => {
            "body" => "SecurityMonitoringRuleHygieneActionBatchRequest",
    },
    "v2.StartSecurityMonitoringRuleProposal" => {
            "body" => "SecurityMonitoringRuleProposalStartRequest",
    },
    "v2.GetSecurityMonitoringRuleProposal" => {
            "proposal_id" => "UUID",
    },
    "v2.TestSecurityMonitoringRule" => {
            "body" => "SecurityMonitoringRuleTestRequest",
    },
    "v2.ValidateSecurityMonitoringRule" => {
            "body" => "SecurityMonitoringRuleValidatePayload",
    },
    "v2.DeleteSecurityMonitoringRule" => {
            "rule_id" => "String",
    },
    "v2.GetSecurityMonitoringRule" => {
            "rule_id" => "String",
    },
    "v2.UpdateSecurityMonitoringRule" => {
            "rule_id" => "String",
            "body" => "SecurityMonitoringRuleUpdatePayload",
    },
    "v2.ConvertExistingSecurityMonitoringRule" => {
            "rule_id" => "String",
    },
    "v2.GetSecurityMonitoringRuleHealth" => {
            "rule_id" => "String",
            "include_log_counts" => "Boolean",
            "include_field_gates" => "Boolean",
    },
    "v2.GetSecurityMonitoringRuleHygieneAction" => {
            "rule_id" => "String",
    },
    "v2.RecordSecurityMonitoringRuleHygieneAction" => {
            "rule_id" => "String",
            "body" => "SecurityMonitoringRuleHygieneActionRequest",
    },
    "v2.RestoreSecurityMonitoringRule" => {
            "rule_id" => "String",
            "version" => "Integer",
    },
    "v2.TestExistingSecurityMonitoringRule" => {
            "rule_id" => "String",
            "body" => "SecurityMonitoringRuleTestRequest",
    },
    "v2.GetRuleVersionHistory" => {
            "rule_id" => "String",
            "page_size" => "Integer",
            "page_number" => "Integer",
    },
    "v2.ListSampleLogGenerationSubscriptions" => {
            "status" => "SampleLogGenerationSubscriptionsStatusFilter",
            "start_timestamp" => "Time",
            "end_timestamp" => "Time",
    },
    "v2.CreateSampleLogGenerationSubscription" => {
            "body" => "SampleLogGenerationSubscriptionCreateRequest",
    },
    "v2.BulkCreateSampleLogGenerationSubscriptions" => {
            "body" => "SampleLogGenerationBulkSubscriptionRequest",
    },
    "v2.DeleteSampleLogGenerationSubscription" => {
            "content_pack_id" => "String",
    },
    "v2.ListSignalGroupingStrategies" => {
            "page_number" => "Integer",
            "page_size" => "Integer",
            "filter_name" => "String",
            "filter_strategy_type" => "SignalGroupingStrategyType",
            "filter_query" => "String",
            "filter_id" => "String",
            "filter_updated_at_from" => "Time",
            "filter_updated_at_to" => "Time",
            "sort" => "SignalGroupingStrategySort",
    },
    "v2.CreateSignalGroupingStrategy" => {
            "body" => "SignalGroupingStrategyCreateRequest",
    },
    "v2.DeleteSignalGroupingStrategy" => {
            "strategy_id" => "String",
            "version" => "Integer",
    },
    "v2.GetSignalGroupingStrategy" => {
            "strategy_id" => "String",
    },
    "v2.UpdateSignalGroupingStrategy" => {
            "strategy_id" => "String",
            "body" => "SignalGroupingStrategyUpdateRequest",
    },
    "v2.DeleteSignalGroupingStrategyConfiguration" => {
            "strategy_id" => "String",
            "version" => "Integer",
    },
    "v2.GetSignalGroupingStrategyConfiguration" => {
            "strategy_id" => "String",
    },
    "v2.UpdateSignalGroupingStrategyConfiguration" => {
            "strategy_id" => "String",
            "body" => "SignalGroupingStrategyConfigurationUpdateRequest",
    },
    "v2.ListSecurityMonitoringSignals" => {
            "filter_query" => "String",
            "filter_from" => "Time",
            "filter_to" => "Time",
            "sort" => "SecurityMonitoringSignalsSort",
            "page_cursor" => "String",
            "page_limit" => "Integer",
    },
    "v2.BulkEditSecurityMonitoringSignalsAssignee" => {
            "body" => "SecurityMonitoringSignalsBulkAssigneeUpdateRequest",
    },
    "v2.BulkEditSecurityMonitoringSignalsState" => {
            "body" => "SecurityMonitoringSignalsBulkStateUpdateRequest",
    },
    "v2.BulkEditSecurityMonitoringSignals" => {
            "body" => "SecurityMonitoringSignalsBulkUpdateRequest",
    },
    "v2.SearchSecurityMonitoringSignals" => {
            "body" => "SecurityMonitoringSignalListRequest",
    },
    "v2.GetSecurityMonitoringSignal" => {
            "signal_id" => "String",
    },
    "v2.EditSecurityMonitoringSignalAssignee" => {
            "signal_id" => "String",
            "body" => "SecurityMonitoringSignalAssigneeUpdateRequest",
    },
    "v2.GetSignalEntities" => {
            "signal_id" => "String",
            "limit" => "Integer",
    },
    "v2.EditSecurityMonitoringSignalIncidents" => {
            "signal_id" => "String",
            "body" => "SecurityMonitoringSignalIncidentsUpdateRequest",
    },
    "v2.GetInvestigationLogQueriesMatchingSignal" => {
            "signal_id" => "String",
    },
    "v2.EditSecurityMonitoringSignalState" => {
            "signal_id" => "String",
            "body" => "SecurityMonitoringSignalStateUpdateRequest",
    },
    "v2.GetSuggestedActionsMatchingSignal" => {
            "signal_id" => "String",
    },
    "v2.EditSecurityMonitoringSignal" => {
            "signal_id" => "String",
            "body" => "SecurityMonitoringSignalUpdateRequest",
    },
    "v2.BulkExportSecurityMonitoringTerraformResources" => {
            "resource_type" => "SecurityMonitoringTerraformResourceType",
            "body" => "SecurityMonitoringTerraformBulkExportRequest",
    },
    "v2.ConvertSecurityMonitoringTerraformResource" => {
            "resource_type" => "SecurityMonitoringTerraformResourceType",
            "body" => "SecurityMonitoringTerraformConvertRequest",
    },
    "v2.ExportSecurityMonitoringTerraformResource" => {
            "resource_type" => "SecurityMonitoringTerraformResourceType",
            "resource_id" => "String",
    },
    "v2.ListSecurityMonitoringHistsignals" => {
            "filter_query" => "String",
            "filter_from" => "Time",
            "filter_to" => "Time",
            "sort" => "SecurityMonitoringSignalsSort",
            "page_cursor" => "String",
            "page_limit" => "Integer",
    },
    "v2.SearchSecurityMonitoringHistsignals" => {
            "body" => "SecurityMonitoringSignalListRequest",
    },
    "v2.GetSecurityMonitoringHistsignal" => {
            "histsignal_id" => "String",
    },
    "v2.ListHistoricalJobs" => {
            "page_size" => "Integer",
            "page_number" => "Integer",
            "sort" => "String",
            "filter_query" => "String",
    },
    "v2.RunHistoricalJob" => {
            "body" => "RunHistoricalJobRequest",
    },
    "v2.ConvertJobResultToSignal" => {
            "body" => "ConvertJobResultsToSignalsRequest",
    },
    "v2.DeleteHistoricalJob" => {
            "job_id" => "String",
    },
    "v2.GetHistoricalJob" => {
            "job_id" => "String",
    },
    "v2.CancelHistoricalJob" => {
            "job_id" => "String",
    },
    "v2.GetSecurityMonitoringHistsignalsByJobId" => {
            "job_id" => "String",
            "filter_query" => "String",
            "filter_from" => "Time",
            "filter_to" => "Time",
            "sort" => "SecurityMonitoringSignalsSort",
            "page_cursor" => "String",
            "page_limit" => "Integer",
    },
    "v2.GetStaticAnalysisDefaultRulesets" => {
            "language" => "String",
    },
    "v2.ListMultipleRulesets" => {
            "body" => "GetMultipleRulesetsRequest",
    },
    "v2.GetStaticAnalysisRuleset" => {
            "ruleset_name" => "String",
            "include_tests" => "Boolean",
            "include_testing_rules" => "Boolean",
    },
    "v2.CreateStaticAnalysisServerAnalysis" => {
            "body" => "AnalysisRequest",
    },
    "v2.CreateStaticAnalysisAst" => {
            "body" => "GetAstRequest",
    },
    "v2.GetStaticAnalysisNodeTypes" => {
            "language" => "String",
    },
    "v2.GetStaticAnalysisTreeSitterWasm" => {
            "file" => "String",
    },
    "v2.UpsertSyncConfig" => {
            "body" => "UpsertCloudInventorySyncConfigRequest",
    },
    "v2.DeleteSyncConfig" => {
            "id" => "String",
    },
    "v2.GetCodeCoverageBranchSummary" => {
            "body" => "BranchCoverageSummaryRequest",
    },
    "v2.GetCodeCoverageCommitSummary" => {
            "body" => "CommitCoverageSummaryRequest",
    },
    "v2.GetCodeCoverageFiles" => {
            "body" => "FilesCoverageRequest",
    },
    "v2.GetCodeCoveragePRSummary" => {
            "body" => "PRCoverageSummaryRequest",
    },
    "v2.GetRuleBasedView" => {
            "to" => "Integer",
            "framework" => "String",
            "version" => "String",
            "query_findings_without_framework_version" => "Boolean",
            "include_rules_without_findings" => "Boolean",
            "is_custom" => "Boolean",
            "query" => "String",
    },
    "v2.ListContainerImages" => {
            "filter_tags" => "String",
            "group_by" => "String",
            "sort" => "String",
            "page_size" => "Integer",
            "page_cursor" => "String",
    },
    "v2.ListContainers" => {
            "filter_tags" => "String",
            "group_by" => "String",
            "sort" => "String",
            "page_size" => "Integer",
            "page_cursor" => "String",
    },
    "v2.GetCostAccountFilters" => {
            "cloud_account_id" => "Integer",
    },
    "v2.UpdateCostAccountFilters" => {
            "cloud_account_id" => "Integer",
            "body" => "AccountFiltersPatchRequest",
    },
    "v2.ListCostAnomalies" => {
            "start" => "Integer",
            "_end" => "Integer",
            "filter" => "String",
            "min_anomalous_threshold" => "String",
            "min_cost_threshold" => "String",
            "dismissal_cause" => "String",
            "order_by" => "String",
            "order" => "String",
            "limit" => "Integer",
            "offset" => "Integer",
            "provider_ids" => "Array<String>",
    },
    "v2.GetCostAnomaly" => {
            "anomaly_id" => "String",
    },
    "v2.CreateCustomAllocationRule" => {
            "body" => "ArbitraryCostUpsertRequest",
    },
    "v2.ReorderCustomAllocationRules" => {
            "body" => "ReorderRuleResourceArray",
    },
    "v2.DeleteCustomAllocationRule" => {
            "rule_id" => "Integer",
    },
    "v2.GetCustomAllocationRule" => {
            "rule_id" => "Integer",
    },
    "v2.UpdateCustomAllocationRule" => {
            "rule_id" => "Integer",
            "body" => "ArbitraryCostUpsertRequest",
    },
    "v2.CreateCostAWSCURConfig" => {
            "body" => "AwsCURConfigPostRequest",
    },
    "v2.DeleteCostAWSCURConfig" => {
            "cloud_account_id" => "Integer",
    },
    "v2.GetCostAWSCURConfig" => {
            "cloud_account_id" => "Integer",
    },
    "v2.UpdateCostAWSCURConfig" => {
            "cloud_account_id" => "Integer",
            "body" => "AwsCURConfigPatchRequest",
    },
    "v2.CreateCostAzureUCConfigs" => {
            "body" => "AzureUCConfigPostRequest",
    },
    "v2.DeleteCostAzureUCConfig" => {
            "cloud_account_id" => "Integer",
    },
    "v2.GetCostAzureUCConfig" => {
            "cloud_account_id" => "Integer",
    },
    "v2.UpdateCostAzureUCConfigs" => {
            "cloud_account_id" => "Integer",
            "body" => "AzureUCConfigPatchRequest",
    },
    "v2.UpsertBudget" => {
            "body" => "BudgetWithEntries",
    },
    "v2.UpsertCustomForecast" => {
            "body" => "CustomForecastUpsertRequest",
    },
    "v2.ValidateBudget" => {
            "body" => "BudgetValidationRequest",
    },
    "v2.DeleteBudget" => {
            "budget_id" => "String",
    },
    "v2.GetBudget" => {
            "budget_id" => "String",
            "actual" => "Boolean",
            "forecast" => "Boolean",
            "start" => "Integer",
            "_end" => "Integer",
    },
    "v2.DeleteCustomForecast" => {
            "budget_id" => "String",
    },
    "v2.GetCustomForecast" => {
            "budget_id" => "String",
    },
    "v2.ListCostCloudAccountsV2" => {
            "filter_cloud" => "String",
    },
    "v2.GetCommitmentsCommitmentList" => {
            "provider" => "CommitmentsProvider",
            "product" => "String",
            "product_scope" => "CommitmentsProductScope",
            "start" => "Integer",
            "_end" => "Integer",
            "filter_by" => "String",
            "commitment_type" => "CommitmentsCommitmentType",
    },
    "v2.GetCommitmentsCoverageScalar" => {
            "provider" => "CommitmentsProvider",
            "product" => "String",
            "product_scope" => "CommitmentsProductScope",
            "start" => "Integer",
            "_end" => "Integer",
            "filter_by" => "String",
    },
    "v2.GetCommitmentsCoverageTimeseries" => {
            "provider" => "CommitmentsProvider",
            "product" => "String",
            "product_scope" => "CommitmentsProductScope",
            "start" => "Integer",
            "_end" => "Integer",
            "filter_by" => "String",
    },
    "v2.GetCommitmentsOnDemandHotspotsScalar" => {
            "provider" => "CommitmentsProvider",
            "product" => "String",
            "product_scope" => "CommitmentsProductScope",
            "start" => "Integer",
            "_end" => "Integer",
            "filter_by" => "String",
    },
    "v2.GetCommitmentsSavingsScalar" => {
            "provider" => "CommitmentsProvider",
            "product" => "String",
            "product_scope" => "CommitmentsProductScope",
            "start" => "Integer",
            "_end" => "Integer",
            "filter_by" => "String",
    },
    "v2.GetCommitmentsSavingsTimeseries" => {
            "provider" => "CommitmentsProvider",
            "product" => "String",
            "product_scope" => "CommitmentsProductScope",
            "start" => "Integer",
            "_end" => "Integer",
            "filter_by" => "String",
    },
    "v2.GetCommitmentsUtilizationScalar" => {
            "provider" => "CommitmentsProvider",
            "product" => "String",
            "product_scope" => "CommitmentsProductScope",
            "start" => "Integer",
            "_end" => "Integer",
            "filter_by" => "String",
            "commitment_type" => "CommitmentsCommitmentType",
    },
    "v2.GetCommitmentsUtilizationTimeseries" => {
            "provider" => "CommitmentsProvider",
            "product" => "String",
            "product_scope" => "CommitmentsProductScope",
            "start" => "Integer",
            "_end" => "Integer",
            "filter_by" => "String",
            "commitment_type" => "CommitmentsCommitmentType",
    },
    "v2.ListCustomCostsFiles" => {
            "page_number" => "Integer",
            "page_size" => "Integer",
            "filter_status" => "String",
            "filter_name" => "String",
            "filter_provider" => "Array<String>",
            "sort" => "String",
    },
    "v2.UploadCustomCostsFile" => {
            "ai_provider" => "Boolean",
            "body" => "Array<CustomCostsFileLineItem>",
    },
    "v2.DeleteCustomCostsFile" => {
            "file_id" => "String",
    },
    "v2.GetCustomCostsFile" => {
            "file_id" => "String",
    },
    "v2.UpdateCustomCostsFile" => {
            "file_id" => "String",
            "body" => "CustomCostsFileUpdateRequest",
    },
    "v2.CreateCostGCPUsageCostConfig" => {
            "body" => "GCPUsageCostConfigPostRequest",
    },
    "v2.DeleteCostGCPUsageCostConfig" => {
            "cloud_account_id" => "Integer",
    },
    "v2.GetCostGCPUsageCostConfig" => {
            "cloud_account_id" => "Integer",
    },
    "v2.UpdateCostGCPUsageCostConfig" => {
            "cloud_account_id" => "Integer",
            "body" => "GCPUsageCostConfigPatchRequest",
    },
    "v2.SearchCostRecommendations" => {
            "page_size" => "Integer",
            "page_token" => "String",
            "body" => "RecommendationsFilterRequest",
    },
    "v2.AggregateCostRecommendations" => {
            "body" => "RecommendationsAggregateRequest",
    },
    "v2.ListCostTagDescriptions" => {
            "filter_cloud" => "String",
    },
    "v2.DeleteCostTagDescriptionByKey" => {
            "tag_key" => "String",
            "cloud" => "String",
    },
    "v2.GetCostTagDescriptionByKey" => {
            "tag_key" => "String",
            "filter_cloud" => "String",
    },
    "v2.UpsertCostTagDescriptionByKey" => {
            "tag_key" => "String",
            "body" => "CostTagDescriptionUpsertRequest",
    },
    "v2.GenerateCostTagDescriptionByKey" => {
            "tag_key" => "String",
    },
    "v2.ListCostTagKeys" => {
            "filter_metric" => "String",
            "filter_tags" => "Array<String>",
    },
    "v2.GetCostTagKey" => {
            "tag_key" => "String",
            "filter_metric" => "String",
            "page_size" => "Integer",
    },
    "v2.ListCostTagMetadata" => {
            "filter_month" => "String",
            "filter_provider" => "String",
            "filter_metric" => "String",
            "filter_tag_key" => "String",
            "filter_daily" => "CostTagMetadataDailyFilter",
    },
    "v2.GetCostTagMetadataCurrency" => {
            "filter_month" => "String",
            "filter_provider" => "String",
    },
    "v2.ListCostTagMetadataMetrics" => {
            "filter_month" => "String",
            "filter_provider" => "String",
    },
    "v2.ListCostTagMetadataMonths" => {
            "filter_provider" => "String",
    },
    "v2.ListCostTagMetadataOrchestrators" => {
            "filter_month" => "String",
            "filter_provider" => "String",
    },
    "v2.ListCostTagKeySources" => {
            "filter_month" => "String",
            "filter_provider" => "String",
            "filter_metric" => "String",
    },
    "v2.ListCostTags" => {
            "filter_metric" => "String",
            "filter_match" => "String",
            "filter_tags" => "Array<String>",
            "filter_tag_keys" => "Array<String>",
            "page_size" => "Integer",
    },
    "v2.CreateUnitCost" => {
            "body" => "UnitCostCreateRequest",
    },
    "v2.DeleteUnitCost" => {
            "unit_cost_id" => "UUID",
    },
    "v2.GetUnitCost" => {
            "unit_cost_id" => "UUID",
    },
    "v2.UpdateUnitCost" => {
            "unit_cost_id" => "UUID",
            "body" => "UnitCostUpdateRequest",
    },
    "v2.CreateTagPipelinesRuleset" => {
            "body" => "CreateRulesetRequest",
    },
    "v2.ReorderTagPipelinesRulesets" => {
            "body" => "ReorderRulesetResourceArray",
    },
    "v2.ValidateQuery" => {
            "body" => "RulesValidateQueryRequest",
    },
    "v2.DeleteTagPipelinesRuleset" => {
            "ruleset_id" => "String",
    },
    "v2.GetTagPipelinesRuleset" => {
            "ruleset_id" => "String",
    },
    "v2.UpdateTagPipelinesRuleset" => {
            "ruleset_id" => "String",
            "body" => "UpdateRulesetRequest",
    },
    "v2.GetMonthlyCostAttribution" => {
            "start_month" => "Time",
            "end_month" => "Time",
            "fields" => "String",
            "sort_direction" => "SortDirection",
            "sort_name" => "String",
            "tag_breakdown_keys" => "String",
            "next_record_id" => "String",
            "include_descendants" => "Boolean",
    },
    "v2.ListTemporaryGrantRequests" => {
            "filter_status" => "TemporaryGrantRequestStatus",
            "page_limit" => "Integer",
            "page_cursor" => "UUID",
            "filter_requested_by_user_id" => "UUID",
    },
    "v2.GetTemporaryGrantRequest" => {
            "request_id" => "UUID",
    },
    "v2.UpdateTemporaryGrantRequest" => {
            "request_id" => "UUID",
            "body" => "TemporaryGrantRequestDecisionRequest",
    },
    "v2.DeleteRequestedTemporaryGrant" => {
            "request_id" => "UUID",
    },
    "v2.GetBillingDimensionMapping" => {
            "filter_month" => "Time",
            "filter_view" => "String",
    },
    "v2.GetCostByOrg" => {
            "start_month" => "Time",
            "end_month" => "Time",
    },
    "v2.GetEstimatedCostByOrg" => {
            "view" => "String",
            "start_month" => "Time",
            "end_month" => "Time",
            "start_date" => "Time",
            "end_date" => "Time",
            "cost_aggregation" => "CostAggregationType",
            "include_connected_accounts" => "Boolean",
    },
    "v2.GetHistoricalCostByOrg" => {
            "start_month" => "Time",
            "view" => "String",
            "end_month" => "Time",
            "include_connected_accounts" => "Boolean",
    },
    "v2.GetHourlyUsage" => {
            "filter_timestamp_start" => "Time",
            "filter_timestamp_end" => "Time",
            "filter_product_families" => "String",
            "filter_include_descendants" => "Boolean",
            "filter_include_connected_accounts" => "Boolean",
            "filter_include_breakdown" => "Boolean",
            "filter_versions" => "String",
            "page_limit" => "Integer",
            "page_next_record_id" => "String",
    },
    "v2.GetUsageMonthlyResources" => {
            "filter_billing_dimension" => "String",
            "filter_month" => "String",
            "filter_view" => "MonthlyResourcesView",
            "filter_include_descendants" => "Boolean",
            "page_limit" => "Integer",
            "page_next_record_id" => "String",
    },
    "v2.GetProjectedCost" => {
            "view" => "String",
            "include_connected_accounts" => "Boolean",
    },
    "v2.ListQuotas" => {
            "quota_namespace" => "String",
            "include_descendants" => "Boolean",
            "page_cursor" => "String",
            "page_limit" => "Integer",
    },
    "v2.CreateQuotas" => {
            "quota_namespace" => "String",
            "include_descendants" => "Boolean",
            "create_only" => "Boolean",
            "body" => "UsageQuotasCreateRequest",
    },
    "v2.DeleteQuota" => {
            "include_descendants" => "Boolean",
            "quota_namespace" => "String",
            "id" => "String",
    },
    "v2.GetQuota" => {
            "include_descendants" => "Boolean",
            "quota_namespace" => "String",
            "id" => "String",
    },
    "v2.UpdateQuota" => {
            "include_descendants" => "Boolean",
            "quota_namespace" => "String",
            "id" => "String",
            "body" => "UsageQuotaUpdateRequest",
    },
    "v2.DeletePendingQuota" => {
            "include_descendants" => "Boolean",
            "quota_namespace" => "String",
            "id" => "String",
    },
    "v2.ListMyTemporaryGrantRequests" => {
            "filter_status" => "TemporaryGrantRequestStatus",
            "page_limit" => "Integer",
            "page_cursor" => "UUID",
    },
    "v2.CreateTemporaryGrantRequest" => {
            "body" => "TemporaryGrantRequestCreateRequest",
    },
    "v2.DeleteTemporaryGrantRequest" => {
            "request_id" => "UUID",
    },
    "v2.GetMyTemporaryGrantRequest" => {
            "request_id" => "UUID",
    },
    "v2.ListAllCSMAgents" => {
            "page" => "Integer",
            "size" => "Integer",
            "query" => "String",
            "order_direction" => "OrderDirection",
    },
    "v2.ListAllCSMServerlessAgents" => {
            "page" => "Integer",
            "size" => "Integer",
            "query" => "String",
            "order_direction" => "OrderDirection",
    },
    "v2.PostOwnershipSettings" => {
            "body" => "OwnershipSettingsRequest",
    },
    "v2.ListOwnershipInferences" => {
            "resource_id" => "String",
    },
    "v2.ListOwnershipHistory" => {
            "resource_id" => "String",
            "cursor" => "String",
            "limit" => "Integer",
    },
    "v2.GetOwnershipInference" => {
            "resource_id" => "String",
            "owner_type" => "OwnershipOwnerType",
            "if_none_match" => "String",
    },
    "v2.GetOwnershipEvidence" => {
            "resource_id" => "String",
            "owner_type" => "OwnershipOwnerType",
            "if_none_match" => "String",
    },
    "v2.CreateOwnershipFeedback" => {
            "resource_id" => "String",
            "owner_type" => "OwnershipOwnerType",
            "body" => "OwnershipFeedbackRequest",
    },
    "v2.ListOwnershipHistoryByOwnerType" => {
            "resource_id" => "String",
            "owner_type" => "OwnershipOwnerType",
            "cursor" => "String",
            "limit" => "Integer",
    },
    "v2.ListCSMAgentlessHosts" => {
            "page" => "Integer",
            "size" => "Integer",
            "query" => "String",
    },
    "v2.GetCSMAgentlessHostFacetInfo" => {
            "facet" => "String",
            "search" => "String",
            "query" => "String",
    },
    "v2.ListCSMUnifiedHosts" => {
            "page" => "Integer",
            "size" => "Integer",
            "query" => "String",
    },
    "v2.GetCSMUnifiedHostFacetInfo" => {
            "facet" => "String",
            "search" => "String",
            "query" => "String",
    },
    "v2.DeleteDashboardListItems" => {
            "dashboard_list_id" => "Integer",
            "body" => "DashboardListDeleteItemsRequest",
    },
    "v2.GetDashboardListItems" => {
            "dashboard_list_id" => "Integer",
    },
    "v2.CreateDashboardListItems" => {
            "dashboard_list_id" => "Integer",
            "body" => "DashboardListAddItemsRequest",
    },
    "v2.UpdateDashboardListItems" => {
            "dashboard_list_id" => "Integer",
            "body" => "DashboardListUpdateItemsRequest",
    },
    "v2.ListSharedDashboardsByDashboardId" => {
            "dashboard_id" => "String",
    },
    "v2.CreateDashboardSecureEmbed" => {
            "dashboard_id" => "String",
            "body" => "SecureEmbedCreateRequest",
    },
    "v2.DeleteDashboardSecureEmbed" => {
            "dashboard_id" => "String",
            "token" => "String",
    },
    "v2.GetDashboardSecureEmbed" => {
            "dashboard_id" => "String",
            "token" => "String",
    },
    "v2.UpdateDashboardSecureEmbed" => {
            "dashboard_id" => "String",
            "token" => "String",
            "body" => "SecureEmbedUpdateRequest",
    },
    "v2.ListDashboardsUsage" => {
            "page_limit" => "Integer",
            "page_offset" => "Integer",
            "filter_edited_before" => "String",
            "filter_viewed_before" => "String",
    },
    "v2.GetDashboardUsage" => {
            "dashboard_id" => "String",
    },
    "v2.GetDataObservabilityMonitorRunStatus" => {
            "run_id" => "String",
    },
    "v2.RunDataObservabilityMonitor" => {
            "monitor_id" => "Integer",
    },
    "v2.CreateDataset" => {
            "body" => "DatasetCreateRequest",
    },
    "v2.DeleteDataset" => {
            "dataset_id" => "String",
    },
    "v2.GetDataset" => {
            "dataset_id" => "String",
    },
    "v2.UpdateDataset" => {
            "dataset_id" => "String",
            "body" => "DatasetUpdateRequest",
    },
    "v2.ExecuteDdsqlTabularQuery" => {
            "body" => "DdsqlTabularQueryRequest",
    },
    "v2.FetchDdsqlTabularQuery" => {
            "body" => "DdsqlTabularQueryFetchRequest",
    },
    "v2.CreateDataDeletionRequest" => {
            "product" => "String",
            "body" => "CreateDataDeletionRequestBody",
    },
    "v2.GetDataDeletionRequests" => {
            "next_page" => "String",
            "product" => "String",
            "query" => "String",
            "status" => "String",
            "page_size" => "Integer",
    },
    "v2.CancelDataDeletionRequest" => {
            "id" => "String",
    },
    "v2.CreateJourney" => {
            "body" => "DemJourneyCreateRequest",
    },
    "v2.DeleteIgnoredInferredJourney" => {
            "journey_id" => "String",
    },
    "v2.SearchInferredJourneys" => {
            "status" => "DemInferredJourneyStatus",
            "q" => "String",
            "app_id" => "String",
    },
    "v2.IgnoreInferredJourney" => {
            "journey_id" => "String",
    },
    "v2.SearchJourneys" => {
            "query" => "String",
            "page_offset" => "Integer",
            "page_limit" => "Integer",
            "creator" => "String",
            "team" => "String",
            "app_id" => "String",
    },
    "v2.BatchGetJourneysByTestSuiteIDs" => {
            "body" => "DemBatchGetJourneysRequest",
    },
    "v2.DeleteJourneyVariant" => {
            "variant_id" => "String",
    },
    "v2.UpdateJourneyVariant" => {
            "variant_id" => "String",
            "body" => "DemVariantRequest",
    },
    "v2.DeleteJourney" => {
            "journey_id" => "String",
    },
    "v2.GetJourney" => {
            "journey_id" => "String",
    },
    "v2.UpdateJourney" => {
            "journey_id" => "String",
            "body" => "DemJourneyCreateRequest",
    },
    "v2.GetJourneyRecommendedTests" => {
            "journey_id" => "String",
    },
    "v2.CreateJourneyVariant" => {
            "journey_id" => "String",
            "body" => "DemVariantRequest",
    },
    "v2.CreateTestSuiteForJourney" => {
            "public_journey_id" => "String",
            "body" => "DemCreateJourneyTestSuiteRequest",
    },
    "v2.ListDeploymentGates" => {
            "filter_service" => "String",
            "filter_env" => "String",
            "filter_identifier" => "String",
            "filter_dry_run" => "Boolean",
            "page_cursor" => "String",
            "page_size" => "Integer",
    },
    "v2.CreateDeploymentGate" => {
            "body" => "CreateDeploymentGateParams",
    },
    "v2.ListDeploymentGateEvaluations" => {
            "filter_from" => "Time",
            "filter_to" => "Time",
            "filter_service" => "Array<String>",
            "filter_env" => "Array<String>",
            "filter_identifier" => "Array<String>",
            "filter_status" => "Array<DeploymentGatesEvaluationResultResponseAttributesGateStatus>",
            "filter_dry_run" => "Boolean",
            "filter_evaluation_id" => "UUID",
            "filter_gate_id" => "UUID",
            "filter_version" => "Array<String>",
            "page_size" => "Integer",
            "page_cursor" => "String",
    },
    "v2.ListDeploymentRuleEvaluations" => {
            "filter_from" => "Time",
            "filter_to" => "Time",
            "filter_gate_evaluation_id" => "UUID",
            "filter_evaluation_id" => "UUID",
            "filter_gate_id" => "UUID",
            "filter_rule_id" => "UUID",
            "filter_service" => "Array<String>",
            "filter_env" => "Array<String>",
            "filter_identifier" => "Array<String>",
            "filter_version" => "Array<String>",
            "filter_status" => "Array<DeploymentGatesEvaluationResultResponseAttributesGateStatus>",
            "filter_type" => "Array<DeploymentGateRuleEvaluationType>",
            "filter_dry_run" => "Boolean",
            "filter_gate_dry_run" => "Boolean",
            "filter_name" => "Array<String>",
            "page_size" => "Integer",
            "page_cursor" => "String",
    },
    "v2.GetDeploymentGateRules" => {
            "gate_id" => "String",
    },
    "v2.CreateDeploymentRule" => {
            "gate_id" => "String",
            "body" => "CreateDeploymentRuleParams",
    },
    "v2.DeleteDeploymentRule" => {
            "gate_id" => "String",
            "id" => "String",
    },
    "v2.GetDeploymentRule" => {
            "gate_id" => "String",
            "id" => "String",
    },
    "v2.UpdateDeploymentRule" => {
            "gate_id" => "String",
            "id" => "String",
            "body" => "UpdateDeploymentRuleParams",
    },
    "v2.DeleteDeploymentGate" => {
            "id" => "String",
    },
    "v2.GetDeploymentGate" => {
            "id" => "String",
    },
    "v2.UpdateDeploymentGate" => {
            "id" => "String",
            "body" => "UpdateDeploymentGateParams",
    },
    "v2.TriggerDeploymentGatesEvaluation" => {
            "body" => "DeploymentGatesEvaluationRequest",
    },
    "v2.GetDeploymentGatesEvaluationResult" => {
            "id" => "UUID",
    },
    "v2.PatchDomainAllowlist" => {
            "body" => "DomainAllowlistRequest",
    },
    "v2.ListDowntimes" => {
            "current_only" => "Boolean",
            "include" => "String",
            "page_offset" => "Integer",
            "page_limit" => "Integer",
    },
    "v2.CreateDowntime" => {
            "body" => "DowntimeCreateRequest",
    },
    "v2.CancelDowntime" => {
            "downtime_id" => "String",
    },
    "v2.GetDowntime" => {
            "downtime_id" => "String",
            "include" => "String",
            "with_run_as" => "Boolean",
    },
    "v2.UpdateDowntime" => {
            "downtime_id" => "String",
            "body" => "DowntimeUpdateRequest",
    },
    "v2.ListMonitorDowntimes" => {
            "monitor_id" => "Integer",
            "page_offset" => "Integer",
            "page_limit" => "Integer",
    },
    "v2.ListErrorTrackingSkipReasons" => {
            "filter_id" => "Array<String>",
            "filter_source" => "Array<ErrorTrackingIngestionSource>",
    },
    "v2.GetErrorTrackingIngestionSummary" => {
            "filter_from" => "Integer",
            "filter_to" => "Integer",
            "filter_query" => "String",
            "filter_source" => "Array<ErrorTrackingIngestionSource>",
    },
    "v2.SearchIssues" => {
            "include" => "Array<SearchIssuesIncludeQueryParameterItem>",
            "body" => "IssuesSearchRequest",
    },
    "v2.GetIssue" => {
            "issue_id" => "String",
            "include" => "Array<GetIssueIncludeQueryParameterItem>",
            "filter_samples_biases" => "Array<IssueSampleBias>",
    },
    "v2.DeleteIssueAssignee" => {
            "issue_id" => "String",
    },
    "v2.UpdateIssueAssignee" => {
            "issue_id" => "String",
            "body" => "IssueUpdateAssigneeRequest",
    },
    "v2.GetIssueImpact" => {
            "issue_id" => "String",
            "filter_from" => "Integer",
            "filter_to" => "Integer",
    },
    "v2.GetErrorTrackingIssueImpactedAccounts" => {
            "issue_id" => "String",
            "filter_from" => "Integer",
            "filter_to" => "Integer",
            "filter_query" => "String",
            "filter_segment_ids" => "Array<String>",
            "filter_segment_names" => "Array<String>",
            "filter_segment_only" => "Boolean",
            "page_size" => "Integer",
    },
    "v2.GetErrorTrackingIssueImpactedUsers" => {
            "issue_id" => "String",
            "filter_from" => "Integer",
            "filter_to" => "Integer",
            "filter_query" => "String",
            "filter_segment_ids" => "Array<String>",
            "filter_segment_names" => "Array<String>",
            "filter_segment_only" => "Boolean",
            "page_size" => "Integer",
    },
    "v2.SnoozeIssue" => {
            "issue_id" => "String",
            "body" => "IssueSnoozeRequest",
    },
    "v2.UpdateIssueState" => {
            "issue_id" => "String",
            "body" => "IssueUpdateStateRequest",
    },
    "v2.AddErrorTrackingIssueTeamOwner" => {
            "issue_id" => "String",
            "body" => "IssueAddTeamOwnerRequest",
    },
    "v2.RemoveErrorTrackingIssueTeamOwner" => {
            "issue_id" => "String",
            "team_id" => "String",
    },
    "v2.GetEUDMDevices" => {
            "bssid" => "Array<String>",
            "page_limit" => "Integer",
            "page_cursor" => "String",
    },
    "v2.GetEUDMDevice" => {
            "device_id" => "String",
    },
    "v2.ListEvents" => {
            "filter_query" => "String",
            "filter_from" => "String",
            "filter_to" => "String",
            "sort" => "EventsSort",
            "page_cursor" => "String",
            "page_limit" => "Integer",
    },
    "v2.CreateEvent" => {
            "body" => "EventCreateRequestPayload",
    },
    "v2.SearchEvents" => {
            "body" => "EventsListRequest",
    },
    "v2.GetEvent" => {
            "event_id" => "String",
    },
    "v2.UpdateEventPipelineOrder" => {
            "body" => "EventPipelineOrderUpdateRequest",
    },
    "v2.CreateEventPipeline" => {
            "body" => "EventPipelineCreateRequest",
    },
    "v2.DeleteEventPipeline" => {
            "pipeline_id" => "String",
    },
    "v2.GetEventPipeline" => {
            "pipeline_id" => "String",
    },
    "v2.UpdateEventPipeline" => {
            "pipeline_id" => "String",
            "body" => "EventPipelineUpdateRequest",
    },
    "v2.ListExperiments" => {
            "concluded_since" => "Time",
            "created_since" => "Time",
            "page_limit" => "Integer",
            "page_offset" => "Integer",
            "protocol_id" => "Array<UUID>",
            "results_updated_before" => "Time",
            "results_updated_since" => "Time",
            "search" => "String",
            "sort" => "String",
            "status" => "Array<String>",
            "tags" => "Array<String>",
    },
    "v2.CreateExperiment" => {
            "body" => "ExperimentsCreateExperimentV2Request",
    },
    "v2.ListBandits" => {
            "page_offset" => "Integer",
            "page_limit" => "Integer",
            "filter_query" => "String",
            "sort" => "String",
            "filter_status" => "Array<String>",
            "filter_subject_type_id" => "Array<UUID>",
            "filter_tags" => "Array<String>",
    },
    "v2.CreateBandit" => {
            "body" => "ExperimentsCreateBanditV2Request",
    },
    "v2.DeleteBandit" => {
            "bandit_id" => "UUID",
    },
    "v2.GetBandit" => {
            "bandit_id" => "UUID",
    },
    "v2.PatchBandit" => {
            "bandit_id" => "UUID",
            "body" => "ExperimentsPatchBanditV2Request",
    },
    "v2.PauseBandit" => {
            "bandit_id" => "UUID",
    },
    "v2.ListBanditPolicies" => {
            "bandit_id" => "UUID",
            "filter_from" => "Time",
            "filter_to" => "Time",
            "page_offset" => "Integer",
            "page_limit" => "Integer",
            "sort" => "String",
    },
    "v2.RefreshBandit" => {
            "bandit_id" => "UUID",
            "full_refresh" => "Boolean",
    },
    "v2.GetBanditResults" => {
            "bandit_id" => "UUID",
            "filter_from" => "Time",
            "filter_to" => "Time",
    },
    "v2.ResumeBandit" => {
            "bandit_id" => "UUID",
    },
    "v2.StartBandit" => {
            "bandit_id" => "UUID",
    },
    "v2.StopBandit" => {
            "bandit_id" => "UUID",
            "body" => "ExperimentsStopBanditV2Request",
    },
    "v2.GetBanditTrafficSummary" => {
            "bandit_id" => "UUID",
            "filter_from" => "Time",
            "filter_to" => "Time",
    },
    "v2.ListExposureSQLModels" => {
            "include" => "Array<String>",
            "include_archived" => "Boolean",
            "page_limit" => "Integer",
            "page_offset" => "Integer",
            "search" => "String",
            "sort" => "String",
    },
    "v2.CreateExposureSQLModel" => {
            "body" => "ExperimentsCreateExposureSQLModelV2Request",
    },
    "v2.GetExposureSQLModel" => {
            "exposure_sql_model_id" => "UUID",
            "include" => "Array<String>",
    },
    "v2.UpdateExposureSQLModel" => {
            "exposure_sql_model_id" => "UUID",
            "include" => "Array<String>",
            "body" => "ExperimentsCreateExposureSQLModelV2Request",
    },
    "v2.ArchiveExposureSQLModel" => {
            "exposure_sql_model_id" => "UUID",
    },
    "v2.UnarchiveExposureSQLModel" => {
            "exposure_sql_model_id" => "UUID",
    },
    "v2.ListHoldouts" => {
            "page_offset" => "Integer",
            "page_limit" => "Integer",
            "search" => "String",
            "status" => "Array<ExperimentsHoldoutFilterStatus>",
            "uses_datadog_feature_flags" => "Boolean",
            "type" => "Array<ExperimentsHoldoutFilterType>",
            "subject_type_id" => "Array<UUID>",
            "eligible_for_experiment_id" => "UUID",
            "sort" => "String",
    },
    "v2.CreateHoldout" => {
            "body" => "ExperimentsCreateHoldoutV2Request",
    },
    "v2.DeleteHoldout" => {
            "holdout_id" => "UUID",
    },
    "v2.GetHoldout" => {
            "holdout_id" => "UUID",
            "include" => "ExperimentsHoldoutInclude",
    },
    "v2.UpdateHoldout" => {
            "holdout_id" => "UUID",
            "body" => "ExperimentsUpdateHoldoutV2Request",
    },
    "v2.GetHoldoutAnalysisPlan" => {
            "holdout_id" => "UUID",
    },
    "v2.UpdateHoldoutAnalysisPlan" => {
            "holdout_id" => "UUID",
            "body" => "ExperimentsHoldoutAnalysisPlanV2Request",
    },
    "v2.ListHoldoutExperiments" => {
            "holdout_id" => "UUID",
            "page_offset" => "Integer",
            "page_limit" => "Integer",
    },
    "v2.GetHoldoutResults" => {
            "holdout_id" => "UUID",
            "phase" => "ExperimentsHoldoutResultsPhase",
    },
    "v2.RefreshHoldoutResults" => {
            "holdout_id" => "UUID",
            "full_refresh" => "Boolean",
    },
    "v2.CancelHoldoutRun" => {
            "holdout_id" => "UUID",
    },
    "v2.ListMetricCollections" => {
            "include" => "Array<String>",
            "page_limit" => "Integer",
            "page_offset" => "Integer",
            "search" => "String",
            "sort" => "String",
    },
    "v2.CreateMetricCollection" => {
            "body" => "ExperimentsCreateMetricCollectionV2Request",
    },
    "v2.DeleteMetricCollection" => {
            "metric_collection_id" => "UUID",
    },
    "v2.GetMetricCollection" => {
            "metric_collection_id" => "UUID",
    },
    "v2.UpdateMetricCollection" => {
            "metric_collection_id" => "UUID",
            "body" => "ExperimentsPatchMetricCollectionV2Request",
    },
    "v2.ListMetricSQLModels" => {
            "include" => "Array<String>",
            "page_limit" => "Integer",
            "page_offset" => "Integer",
            "sort" => "String",
    },
    "v2.CreateMetricSQLModel" => {
            "body" => "ExperimentsCreateMetricSQLModelV2Request",
    },
    "v2.GetMetricSQLModel" => {
            "include" => "Array<String>",
            "metric_sql_model_id" => "UUID",
    },
    "v2.UpdateMetricSQLModel" => {
            "metric_sql_model_id" => "UUID",
            "body" => "ExperimentsCreateMetricSQLModelV2Request",
    },
    "v2.ListMetrics" => {
            "include" => "Array<String>",
            "page_limit" => "Integer",
            "page_offset" => "Integer",
            "search" => "String",
            "sort" => "String",
    },
    "v2.CreateMetric" => {
            "body" => "ExperimentsCreateMetricV2Request",
    },
    "v2.DeleteMetric" => {
            "metric_id" => "UUID",
    },
    "v2.GetMetric" => {
            "include" => "Array<String>",
            "metric_id" => "UUID",
    },
    "v2.UpdateMetric" => {
            "metric_id" => "UUID",
            "body" => "ExperimentsUpdateMetricV2Request",
    },
    "v2.ListExperimentProtocols" => {
            "filter_status" => "Array<ExperimentsPublicProtocolResponseDataAttributesStatus>",
            "filter_primary_metric_id" => "UUID",
            "filter_query" => "String",
            "filter_subject_type_id" => "UUID",
            "page_limit" => "Integer",
            "page_offset" => "Integer",
            "sort" => "String",
    },
    "v2.CreateExperimentProtocol" => {
            "body" => "ExperimentsCreateExperimentProtocolRequest",
    },
    "v2.DeleteExperimentProtocol" => {
            "protocol_id" => "UUID",
            "expected_updated_at" => "String",
    },
    "v2.GetExperimentProtocol" => {
            "protocol_id" => "UUID",
    },
    "v2.PatchExperimentProtocol" => {
            "protocol_id" => "UUID",
            "body" => "ExperimentsPatchExperimentProtocolRequest",
    },
    "v2.ReplaceExperimentProtocol" => {
            "protocol_id" => "UUID",
            "expected_updated_at" => "String",
            "body" => "ExperimentsReplaceExperimentProtocolRequest",
    },
    "v2.ArchiveExperimentProtocol" => {
            "protocol_id" => "UUID",
            "expected_updated_at" => "String",
    },
    "v2.PublishExperimentProtocol" => {
            "protocol_id" => "UUID",
    },
    "v2.RefreshExperimentResultsForOrg" => {
            "full_refresh" => "Boolean",
    },
    "v2.ListSubjectTypes" => {
            "include" => "String",
            "page_limit" => "Integer",
            "page_offset" => "Integer",
            "search" => "String",
            "sort" => "String",
    },
    "v2.CreateSubjectType" => {
            "body" => "ExperimentsCreateSubjectTypeV2Request",
    },
    "v2.DeleteSubjectType" => {
            "subject_type_id" => "UUID",
    },
    "v2.GetSubjectType" => {
            "include" => "String",
            "subject_type_id" => "UUID",
    },
    "v2.PatchSubjectType" => {
            "subject_type_id" => "UUID",
            "body" => "ExperimentsPatchSubjectTypeV2Request",
    },
    "v2.SetDefaultSubjectType" => {
            "subject_type_id" => "UUID",
    },
    "v2.DeleteExperiment" => {
            "experiment_id" => "UUID",
    },
    "v2.GetExperiment" => {
            "experiment_id" => "UUID",
    },
    "v2.PatchExperiment" => {
            "experiment_id" => "UUID",
            "body" => "ExperimentsPatchExperimentV2Request",
    },
    "v2.GetExperimentAnalysisPlan" => {
            "experiment_id" => "UUID",
    },
    "v2.UpdateExperimentAnalysisPlanAttributes" => {
            "experiment_id" => "UUID",
            "body" => "ExperimentsAnalysisPlanWriteV2Request",
    },
    "v2.CancelExperiment" => {
            "experiment_id" => "UUID",
            "body" => "ExperimentsCancelExperimentV2Request",
    },
    "v2.ConcludeExperiment" => {
            "experiment_id" => "UUID",
            "body" => "ExperimentsConcludeExperimentV2Request",
    },
    "v2.GetExperimentDiagnostics" => {
            "experiment_id" => "UUID",
    },
    "v2.ListExperimentHoldouts" => {
            "experiment_id" => "UUID",
    },
    "v2.AttachExperimentHoldout" => {
            "experiment_id" => "UUID",
            "body" => "ExperimentsAttachExperimentHoldoutV2Request",
    },
    "v2.UpdateExperimentHoldoutOrder" => {
            "experiment_id" => "UUID",
            "body" => "ExperimentsUpdateExperimentHoldoutOrderV2Request",
    },
    "v2.DetachExperimentHoldout" => {
            "experiment_id" => "UUID",
            "holdout_id" => "UUID",
    },
    "v2.ListExperimentMetricGroups" => {
            "experiment_id" => "UUID",
    },
    "v2.CreateExperimentMetricGroup" => {
            "experiment_id" => "UUID",
            "body" => "ExperimentsCreateExperimentMetricGroupV2Request",
    },
    "v2.CreateExperimentMetricGroupFromCollection" => {
            "experiment_id" => "UUID",
            "metric_collection_id" => "UUID",
    },
    "v2.DeleteExperimentMetricGroup" => {
            "experiment_id" => "UUID",
            "metric_group_id" => "UUID",
    },
    "v2.UpdateExperimentMetricGroup" => {
            "experiment_id" => "UUID",
            "metric_group_id" => "UUID",
            "body" => "ExperimentsPatchExperimentMetricGroupV2Request",
    },
    "v2.GetExperimentResults" => {
            "experiment_id" => "UUID",
    },
    "v2.RefreshExperimentResults" => {
            "experiment_id" => "UUID",
            "full_refresh" => "Boolean",
    },
    "v2.StartExperiment" => {
            "experiment_id" => "UUID",
            "body" => "ExperimentsStartExperimentV2Request",
    },
    "v2.GetExperimentTrafficSummary" => {
            "experiment_id" => "UUID",
    },
    "v2.ListFeatureFlags" => {
            "key" => "String",
            "is_archived" => "Boolean",
            "limit" => "Integer",
            "offset" => "Integer",
            "tags" => "Array<String>",
            "teams" => "Array<String>",
            "production_status" => "Array<FeatureFlagProductionStatus>",
            "distribution_channel" => "FeatureFlagDistributionChannel",
            "search" => "String",
            "value_type" => "Array<ValueType>",
            "created_by" => "Array<UUID>",
            "flag_ids" => "Array<UUID>",
            "staleness_status" => "FeatureFlagStalenessStatus",
            "saved_filter_id" => "UUID",
            "sort" => "String",
            "page_limit" => "Integer",
            "page_offset" => "Integer",
    },
    "v2.CreateFeatureFlag" => {
            "creation_source" => "FeatureFlagCreationSource",
            "body" => "CreateFeatureFlagRequest",
    },
    "v2.ListFeatureFlagsEnvironments" => {
            "name" => "String",
            "key" => "String",
            "dd_env" => "String",
            "limit" => "Integer",
            "offset" => "Integer",
    },
    "v2.CreateFeatureFlagsEnvironment" => {
            "body" => "CreateEnvironmentRequest",
    },
    "v2.DeleteFeatureFlagsEnvironment" => {
            "environment_id" => "UUID",
    },
    "v2.GetFeatureFlagsEnvironment" => {
            "environment_id" => "UUID",
    },
    "v2.UpdateFeatureFlagsEnvironment" => {
            "environment_id" => "UUID",
            "body" => "UpdateEnvironmentRequest",
    },
    "v2.PauseExposureSchedule" => {
            "exposure_schedule_id" => "UUID",
    },
    "v2.ResumeExposureSchedule" => {
            "exposure_schedule_id" => "UUID",
    },
    "v2.StartExposureSchedule" => {
            "exposure_schedule_id" => "UUID",
    },
    "v2.StopExposureSchedule" => {
            "exposure_schedule_id" => "UUID",
    },
    "v2.ListFeatureFlagHistory" => {
            "start_date" => "Time",
            "end_date" => "Time",
            "teams" => "Array<String>",
            "tags" => "Array<String>",
            "feature_flag_id" => "UUID",
            "environment_id" => "UUID",
            "include_suggestion_events" => "Boolean",
            "page_limit" => "Integer",
            "page_offset" => "Integer",
    },
    "v2.ExportFeatureFlagHistory" => {
            "start_date" => "Time",
            "end_date" => "Time",
            "teams" => "Array<String>",
            "tags" => "Array<String>",
            "feature_flag_id" => "UUID",
            "environment_id" => "UUID",
            "include_suggestion_events" => "Boolean",
    },
    "v2.ListSavedFilters" => {
            "search" => "String",
            "offset" => "Integer",
            "include_archived" => "Boolean",
            "include_rules" => "Boolean",
    },
    "v2.CreateSavedFilter" => {
            "body" => "CreateSavedFilterRequest",
    },
    "v2.GetSavedFilter" => {
            "saved_filter_id" => "UUID",
    },
    "v2.UpdateSavedFilterAttributes" => {
            "saved_filter_id" => "UUID",
            "body" => "PatchSavedFilterRequest",
    },
    "v2.ArchiveSavedFilter" => {
            "saved_filter_id" => "UUID",
    },
    "v2.DeleteFlagSuggestion" => {
            "suggestion_id" => "UUID",
    },
    "v2.GetFlagSuggestion" => {
            "suggestion_id" => "UUID",
    },
    "v2.ApplyFlagSuggestion" => {
            "suggestion_id" => "UUID",
    },
    "v2.ApproveFlagSuggestion" => {
            "suggestion_id" => "UUID",
            "body" => "ApproveFlagSuggestionRequest",
    },
    "v2.RejectFlagSuggestion" => {
            "suggestion_id" => "UUID",
            "body" => "RejectFlagSuggestionRequest",
    },
    "v2.GetFeatureFlag" => {
            "feature_flag_id" => "UUID",
    },
    "v2.UpdateFeatureFlag" => {
            "creation_source" => "FeatureFlagCreationSource",
            "feature_flag_id" => "UUID",
            "body" => "UpdateFeatureFlagRequest",
    },
    "v2.ArchiveFeatureFlag" => {
            "creation_source" => "FeatureFlagCreationSource",
            "feature_flag_id" => "UUID",
    },
    "v2.CreateAllocationsForFeatureFlagInEnvironment" => {
            "feature_flag_id" => "UUID",
            "environment_id" => "UUID",
            "body" => "CreateAllocationsRequest",
    },
    "v2.UpdateAllocationsForFeatureFlagInEnvironment" => {
            "feature_flag_id" => "UUID",
            "environment_id" => "UUID",
            "default_variant_key" => "String",
            "body" => "OverwriteAllocationsRequest",
    },
    "v2.DisableFeatureFlagEnvironment" => {
            "feature_flag_id" => "UUID",
            "environment_id" => "UUID",
    },
    "v2.EnableFeatureFlagEnvironment" => {
            "feature_flag_id" => "UUID",
            "environment_id" => "UUID",
    },
    "v2.UpdateFeatureFlagApprovals" => {
            "feature_flag_id" => "UUID",
            "body" => "UpdateFeatureFlagApprovalsRequest",
    },
    "v2.CreateFlagSuggestion" => {
            "feature_flag_id" => "UUID",
            "body" => "CreateFlagSuggestionRequest",
    },
    "v2.UnarchiveFeatureFlag" => {
            "creation_source" => "FeatureFlagCreationSource",
            "feature_flag_id" => "UUID",
    },
    "v2.CreateVariantForFeatureFlag" => {
            "creation_source" => "FeatureFlagCreationSource",
            "feature_flag_id" => "UUID",
            "body" => "CreateVariantRequest",
    },
    "v2.DeleteVariantFromFeatureFlag" => {
            "creation_source" => "FeatureFlagCreationSource",
            "feature_flag_id" => "UUID",
            "variant_id" => "UUID",
    },
    "v2.UpdateVariantForFeatureFlag" => {
            "creation_source" => "FeatureFlagCreationSource",
            "feature_flag_id" => "UUID",
            "variant_id" => "UUID",
            "body" => "UpdateVariantRequest",
    },
    "v2.ListFolders" => {
            "filter_favorited" => "Boolean",
            "filter_q" => "String",
            "filter_author_id" => "String",
            "filter_team_id" => "String",
            "filter_root_only" => "Boolean",
            "filter_resource_id" => "String",
            "page_number" => "Integer",
            "page_size" => "Integer",
            "sort" => "String",
    },
    "v2.CreateFolder" => {
            "body" => "FolderCreateRequest",
    },
    "v2.RemoveFolderItemParent" => {
            "item" => "String",
    },
    "v2.UpdateFolderItemParent" => {
            "item" => "String",
            "body" => "FolderItemParentRequest",
    },
    "v2.AddFolderItemParent" => {
            "item" => "String",
            "body" => "FolderItemParentAddRequest",
    },
    "v2.DeleteFolder" => {
            "folder_id" => "UUID",
    },
    "v2.GetFolder" => {
            "folder_id" => "UUID",
            "include" => "FolderInclude",
    },
    "v2.UpdateFolder" => {
            "folder_id" => "UUID",
            "body" => "FolderUpdateRequest",
    },
    "v2.ListFolderItems" => {
            "folder_id" => "UUID",
    },
    "v2.RemoveFolderItems" => {
            "folder_id" => "UUID",
            "body" => "FolderItemsRequest",
    },
    "v2.AddFolderItems" => {
            "folder_id" => "UUID",
            "body" => "FolderItemsRequest",
    },
    "v2.CreateForm" => {
            "body" => "CreateFormRequest",
    },
    "v2.CreateAndPublishForm" => {
            "body" => "CreateFormRequest",
    },
    "v2.DeleteForm" => {
            "form_id" => "UUID",
    },
    "v2.GetForm" => {
            "form_id" => "UUID",
            "version" => "String",
    },
    "v2.UpdateForm" => {
            "form_id" => "UUID",
            "body" => "UpdateFormRequest",
    },
    "v2.CloneForm" => {
            "form_id" => "UUID",
            "body" => "CloneFormRequest",
    },
    "v2.PublishForm" => {
            "form_id" => "UUID",
            "body" => "PublishFormRequest",
    },
    "v2.UpsertFormVersion" => {
            "form_id" => "UUID",
            "body" => "UpsertFormVersionRequest",
    },
    "v2.UpsertAndPublishFormVersion" => {
            "form_id" => "UUID",
            "body" => "UpsertAndPublishFormVersionRequest",
    },
    "v2.ListGlobalOrgs" => {
            "user_handle" => "String",
            "page_limit" => "Integer",
            "page_cursor" => "String",
    },
    "v2.UpdateLoginOrgConfigsMaxSessionDuration" => {
            "body" => "MaxSessionDurationUpdateRequest",
    },
    "v2.ListOrgs" => {
            "filter_name" => "String",
    },
    "v2.UpdateOrgSamlConfigurations" => {
            "body" => "OrgSAMLPreferencesUpdateRequest",
    },
    "v2.GetOrgConfig" => {
            "org_config_name" => "String",
    },
    "v2.UpdateOrgConfig" => {
            "org_config_name" => "String",
            "body" => "OrgConfigWriteRequest",
    },
    "v2.UploadIdPMetadata" => {
            "idp_file" => "File",
    },
    "v2.GetSAMLConfiguration" => {
            "saml_config_uuid" => "String",
    },
    "v2.UpdateSAMLConfiguration" => {
            "saml_config_uuid" => "String",
            "body" => "SAMLConfigurationUpdateRequest",
    },
    "v2.GetGovernanceControl" => {
            "detection_type" => "String",
    },
    "v2.UpdateGovernanceControl" => {
            "detection_type" => "String",
            "body" => "GovernanceControlUpdateRequest",
    },
    "v2.ListGovernanceControlDetections" => {
            "detection_type" => "String",
            "filter_state" => "String",
            "filter_query" => "String",
            "sort" => "String",
            "page_number" => "Integer",
            "page_size" => "Integer",
    },
    "v2.GetGovernanceControlNotificationSettings" => {
            "detection_type" => "String",
    },
    "v2.UpdateGovernanceControlNotificationSettings" => {
            "detection_type" => "String",
            "body" => "ControlNotificationSettingsUpdateRequest",
    },
    "v2.MitigateGovernanceDetections" => {
            "body" => "GovernanceMitigationRequest",
    },
    "v2.GetGovernanceDetection" => {
            "detection_id" => "String",
    },
    "v2.UpdateGovernanceDetection" => {
            "detection_id" => "String",
            "body" => "GovernanceControlDetectionUpdateRequest",
    },
    "v2.ListGovernanceInsights" => {
            "filter_product" => "Array<String>",
    },
    "v2.UpdateGovernanceNotificationSettings" => {
            "body" => "GovernanceNotificationSettingsUpdateRequest",
    },
    "v2.CreateTelemetryQuota" => {
            "body" => "TelemetryQuotaCreateRequest",
    },
    "v2.DeleteTelemetryQuota" => {
            "quota_id" => "UUID",
    },
    "v2.GetTelemetryQuota" => {
            "quota_id" => "UUID",
    },
    "v2.UpdateTelemetryQuota" => {
            "quota_id" => "UUID",
            "body" => "TelemetryQuotaUpdateRequest",
    },
    "v2.ListTagRules" => {
            "include_disabled" => "Boolean",
            "include_deleted" => "Boolean",
            "include" => "TagRuleInclude",
            "filter_source" => "TagRuleSource",
            "ts_start" => "Integer",
            "ts_end" => "Integer",
    },
    "v2.CreateTagRule" => {
            "body" => "TagRuleCreateRequest",
    },
    "v2.DeleteTagRule" => {
            "rule_id" => "String",
            "hard_delete" => "Boolean",
    },
    "v2.GetTagRule" => {
            "rule_id" => "String",
            "include" => "TagRuleInclude",
            "ts_start" => "Integer",
            "ts_end" => "Integer",
    },
    "v2.UpdateTagRule" => {
            "rule_id" => "String",
            "body" => "TagRuleUpdateRequest",
    },
    "v2.GetTagRuleScore" => {
            "rule_id" => "String",
            "ts_start" => "Integer",
            "ts_end" => "Integer",
    },
    "v2.ListGPUBenchmarks" => {
            "filter_name" => "String",
            "filter_deployment_source" => "GpuBenchmarkDeploymentSource",
            "filter_deployment_tag_key" => "GpuBenchmarkDeploymentTagKey",
            "filter_deployment_name" => "String",
            "filter_deployment_env" => "String",
            "filter_deployment_namespace" => "String",
            "filter_deployment_datacenter" => "String",
            "page_limit" => "Integer",
            "page_offset" => "Integer",
    },
    "v2.CreateGPUBenchmark" => {
            "body" => "GpuBenchmarkCreateRequest",
    },
    "v2.ListGPUBenchmarkDatasets" => {
            "page_limit" => "Integer",
            "page_offset" => "Integer",
    },
    "v2.CreateGPUBenchmarkDataset" => {
            "body" => "GpuBenchmarkDatasetCreateRequest",
    },
    "v2.DeleteGPUBenchmarkDataset" => {
            "dataset_id" => "UUID",
    },
    "v2.GetGPUBenchmarkDataset" => {
            "dataset_id" => "UUID",
    },
    "v2.CompleteGPUBenchmarkDataset" => {
            "dataset_id" => "UUID",
            "body" => "GpuBenchmarkDatasetCompleteRequest",
    },
    "v2.UploadGPUBenchmarkDatasetPart" => {
            "dataset_id" => "UUID",
            "part" => "Integer",
            "file" => "File",
    },
    "v2.GetGPUBenchmarkRun" => {
            "run_id" => "UUID",
    },
    "v2.CancelGPUBenchmarkRun" => {
            "run_id" => "UUID",
    },
    "v2.CompareGPUBenchmarkRun" => {
            "run_id" => "UUID",
            "with" => "UUID",
    },
    "v2.DeclareGPUBenchmarkRunEndpointConfig" => {
            "run_id" => "UUID",
            "body" => "GpuBenchmarkEndpointConfigRequest",
    },
    "v2.GetGPUBenchmarkSweep" => {
            "sweep_id" => "UUID",
    },
    "v2.CancelGPUBenchmarkSweep" => {
            "sweep_id" => "UUID",
    },
    "v2.CompareGPUBenchmarkSweep" => {
            "sweep_id" => "UUID",
            "with" => "UUID",
    },
    "v2.TestGPUBenchmarkConnection" => {
            "body" => "GpuBenchmarkConnectionTestRequest",
    },
    "v2.DeleteGPUBenchmark" => {
            "benchmark_id" => "UUID",
    },
    "v2.GetGPUBenchmark" => {
            "benchmark_id" => "UUID",
    },
    "v2.UpdateGPUBenchmark" => {
            "benchmark_id" => "UUID",
            "body" => "GpuBenchmarkUpdateRequest",
    },
    "v2.ListGPUBenchmarkRuns" => {
            "benchmark_id" => "UUID",
            "filter_sweep_id" => "UUID",
            "page_limit" => "Integer",
            "page_offset" => "Integer",
    },
    "v2.CreateGPUBenchmarkRun" => {
            "benchmark_id" => "UUID",
            "idempotency_key" => "String",
    },
    "v2.ImportGPUBenchmarkRun" => {
            "benchmark_id" => "UUID",
            "file" => "File",
    },
    "v2.ListGPUBenchmarkSweeps" => {
            "benchmark_id" => "UUID",
            "page_limit" => "Integer",
            "page_offset" => "Integer",
    },
    "v2.CreateGPUBenchmarkSweep" => {
            "benchmark_id" => "UUID",
            "idempotency_key" => "String",
            "body" => "GpuBenchmarkSweepCreateRequest",
    },
    "v2.CreateHamrOrgConnection" => {
            "body" => "HamrOrgConnectionRequest",
    },
    "v2.UpdateIdentityProvider" => {
            "idp_id" => "String",
            "body" => "IdentityProviderUpdateRequest",
    },
    "v2.ListIdentityProviderUsers" => {
            "idp_id" => "String",
            "page_size" => "Integer",
            "page_number" => "Integer",
            "sort" => "String",
            "sort_dir" => "QuerySortOrder",
            "filter" => "String",
            "filter_status" => "String",
    },
    "v2.DeleteEntityIntegrationConfig" => {
            "integration_id" => "String",
    },
    "v2.GetEntityIntegrationConfig" => {
            "integration_id" => "String",
    },
    "v2.UpdateEntityIntegrationConfig" => {
            "integration_id" => "String",
            "body" => "EntityIntegrationConfigRequest",
    },
    "v2.ListIncidents" => {
            "include" => "Array<IncidentRelatedObject>",
            "page_size" => "Integer",
            "page_offset" => "Integer",
    },
    "v2.CreateIncident" => {
            "body" => "IncidentCreateRequest",
    },
    "v2.ListGlobalIncidentHandles" => {
            "include" => "String",
    },
    "v2.CreateGlobalIncidentHandle" => {
            "include" => "String",
            "body" => "IncidentHandleRequest",
    },
    "v2.UpdateGlobalIncidentHandle" => {
            "include" => "String",
            "body" => "IncidentHandleRequest",
    },
    "v2.DeleteGlobalIncidentHandle" => {
            "incident_handle_id" => "UUID",
    },
    "v2.UpdateGlobalIncidentSettings" => {
            "body" => "GlobalIncidentSettingsRequest",
    },
    "v2.CreateIncidentGoogleChatConfiguration" => {
            "body" => "IncidentGoogleChatConfigurationRequest",
    },
    "v2.UpdateIncidentGoogleChatConfiguration" => {
            "id" => "UUID",
            "body" => "IncidentGoogleChatConfigurationPatchRequest",
    },
    "v2.CreateIncidentGoogleMeetConfiguration" => {
            "body" => "IncidentGoogleMeetConfigurationRequest",
    },
    "v2.UpdateIncidentGoogleMeetConfiguration" => {
            "id" => "UUID",
            "body" => "IncidentGoogleMeetConfigurationPatchRequest",
    },
    "v2.CreateIncidentImpactField" => {
            "body" => "IncidentImpactFieldRequest",
    },
    "v2.DeleteIncidentImpactField" => {
            "field_id" => "UUID",
    },
    "v2.UpdateIncidentImpactField" => {
            "field_id" => "UUID",
            "body" => "IncidentImpactFieldRequest",
    },
    "v2.ListIncidentNotificationRules" => {
            "include" => "String",
    },
    "v2.CreateIncidentNotificationRule" => {
            "body" => "CreateIncidentNotificationRuleRequest",
    },
    "v2.DeleteIncidentNotificationRule" => {
            "id" => "UUID",
            "include" => "String",
    },
    "v2.GetIncidentNotificationRule" => {
            "id" => "UUID",
            "include" => "String",
    },
    "v2.UpdateIncidentNotificationRule" => {
            "id" => "UUID",
            "include" => "String",
            "body" => "PutIncidentNotificationRuleRequest",
    },
    "v2.ListIncidentNotificationTemplates" => {
            "filter_incident_type" => "UUID",
            "include" => "String",
    },
    "v2.CreateIncidentNotificationTemplate" => {
            "body" => "CreateIncidentNotificationTemplateRequest",
    },
    "v2.DeleteIncidentNotificationTemplate" => {
            "id" => "UUID",
            "include" => "String",
    },
    "v2.GetIncidentNotificationTemplate" => {
            "id" => "UUID",
            "include" => "String",
    },
    "v2.UpdateIncidentNotificationTemplate" => {
            "id" => "UUID",
            "include" => "String",
            "body" => "PatchIncidentNotificationTemplateRequest",
    },
    "v2.ListIncidentPostmortemTemplates" => {
            "filter_incident_type" => "UUID",
            "sort" => "String",
    },
    "v2.CreateIncidentPostmortemTemplate" => {
            "body" => "PostmortemTemplateRequest",
    },
    "v2.DeleteIncidentPostmortemTemplate" => {
            "template_id" => "String",
    },
    "v2.GetIncidentPostmortemTemplate" => {
            "template_id" => "String",
    },
    "v2.UpdateIncidentPostmortemTemplate" => {
            "template_id" => "String",
            "body" => "PostmortemTemplateRequest",
    },
    "v2.ListIncidentRules" => {
            "filter_task_id" => "String",
            "filter_trigger" => "String",
            "incident_type_uuid" => "UUID",
    },
    "v2.CreateIncidentRule" => {
            "body" => "IncidentRuleRequest",
    },
    "v2.DeleteIncidentRule" => {
            "rule_id" => "UUID",
    },
    "v2.GetIncidentRule" => {
            "rule_id" => "UUID",
    },
    "v2.UpdateIncidentRule" => {
            "rule_id" => "UUID",
            "body" => "IncidentRulePatchRequest",
    },
    "v2.ListIncidentStatuses" => {
            "filter_incident_type" => "UUID",
            "filter_enabled" => "Boolean",
            "filter_with_archived" => "Boolean",
            "include" => "String",
    },
    "v2.CreateIncidentStatus" => {
            "include" => "String",
            "body" => "IncidentStatusRequest",
    },
    "v2.DeleteIncidentStatus" => {
            "status_id" => "UUID",
    },
    "v2.GetIncidentStatus" => {
            "status_id" => "UUID",
            "include" => "String",
    },
    "v2.UpdateIncidentStatus" => {
            "status_id" => "UUID",
            "include" => "String",
            "body" => "IncidentStatusPatchRequest",
    },
    "v2.ListIncidentTransitionForms" => {
            "filter_incident_type" => "UUID",
    },
    "v2.CreateIncidentTransitionForm" => {
            "body" => "IncidentTransitionFormRequest",
    },
    "v2.UpdateIncidentTransitionForm" => {
            "transition_form_id" => "UUID",
            "body" => "IncidentTransitionFormPatchRequest",
    },
    "v2.ListIncidentTypes" => {
            "include_deleted" => "Boolean",
    },
    "v2.CreateIncidentType" => {
            "body" => "IncidentTypeCreateRequest",
    },
    "v2.ListOrgSettings" => {
            "page_size" => "Integer",
            "page_offset" => "Integer",
            "include_deleted" => "Boolean",
            "include" => "String",
    },
    "v2.DeleteIncidentType" => {
            "incident_type_id" => "String",
    },
    "v2.GetIncidentType" => {
            "incident_type_id" => "String",
    },
    "v2.UpdateIncidentType" => {
            "incident_type_id" => "String",
            "body" => "IncidentTypePatchRequest",
    },
    "v2.GetOrgSettingsByIncidentType" => {
            "incident_type_id" => "UUID",
            "include" => "String",
    },
    "v2.ListIncidentUserDefinedFields" => {
            "page_size" => "Integer",
            "page_number" => "Integer",
            "include_deleted" => "Boolean",
            "filter_incident_type" => "String",
            "include" => "String",
    },
    "v2.CreateIncidentUserDefinedField" => {
            "include" => "String",
            "body" => "IncidentUserDefinedFieldCreateRequest",
    },
    "v2.DeleteIncidentUserDefinedField" => {
            "field_id" => "String",
    },
    "v2.GetIncidentUserDefinedField" => {
            "field_id" => "String",
            "include" => "String",
    },
    "v2.UpdateIncidentUserDefinedField" => {
            "field_id" => "String",
            "include" => "String",
            "body" => "IncidentUserDefinedFieldUpdateRequest",
    },
    "v2.ListIncidentUserDefinedRoles" => {
            "filter_incident_type" => "UUID",
            "include" => "String",
    },
    "v2.CreateIncidentUserDefinedRole" => {
            "include" => "String",
            "body" => "IncidentUserDefinedRoleRequest",
    },
    "v2.DeleteIncidentUserDefinedRole" => {
            "role_id" => "UUID",
    },
    "v2.GetIncidentUserDefinedRole" => {
            "role_id" => "UUID",
            "include" => "String",
    },
    "v2.UpdateIncidentUserDefinedRole" => {
            "role_id" => "UUID",
            "include" => "String",
            "body" => "IncidentUserDefinedRolePatchRequest",
    },
    "v2.ImportIncident" => {
            "include" => "Array<IncidentImportRelatedObject>",
            "body" => "IncidentImportRequest",
    },
    "v2.SearchIncidents" => {
            "include" => "IncidentRelatedObject",
            "query" => "String",
            "sort" => "IncidentSearchSortOrder",
            "page_size" => "Integer",
            "page_offset" => "Integer",
    },
    "v2.DeleteIncident" => {
            "incident_id" => "String",
    },
    "v2.GetIncident" => {
            "incident_id" => "String",
            "include" => "Array<IncidentRelatedObject>",
    },
    "v2.UpdateIncident" => {
            "incident_id" => "String",
            "include" => "Array<IncidentRelatedObject>",
            "body" => "IncidentUpdateRequest",
    },
    "v2.GetIncidentAIPostmortem" => {
            "incident_id" => "String",
    },
    "v2.ListIncidentAttachments" => {
            "incident_id" => "String",
            "filter_attachment_type" => "String",
            "include" => "String",
    },
    "v2.CreateIncidentAttachment" => {
            "incident_id" => "String",
            "include" => "String",
            "body" => "CreateAttachmentRequest",
    },
    "v2.CreateIncidentPostmortemAttachment" => {
            "incident_id" => "String",
            "body" => "PostmortemAttachmentRequest",
    },
    "v2.DeleteIncidentAttachment" => {
            "incident_id" => "String",
            "attachment_id" => "String",
    },
    "v2.UpdateIncidentAttachment" => {
            "incident_id" => "String",
            "attachment_id" => "String",
            "include" => "String",
            "body" => "PatchAttachmentRequest",
    },
    "v2.CreatePageFromIncident" => {
            "incident_id" => "String",
            "body" => "IncidentCreatePageFromIncidentRequest",
    },
    "v2.UpdateIncidentConfiguration" => {
            "incident_id" => "String",
            "body" => "IncidentConfigurationPatchRequest",
    },
    "v2.CreateIncidentConfiguration" => {
            "incident_id" => "String",
            "body" => "IncidentConfigurationRequest",
    },
    "v2.ListIncidentImpacts" => {
            "incident_id" => "String",
            "include" => "Array<IncidentImpactRelatedObject>",
    },
    "v2.CreateIncidentImpact" => {
            "incident_id" => "String",
            "include" => "Array<IncidentImpactRelatedObject>",
            "body" => "IncidentImpactCreateRequest",
    },
    "v2.DeleteIncidentImpact" => {
            "incident_id" => "String",
            "impact_id" => "String",
    },
    "v2.PatchIncidentImpact" => {
            "incident_id" => "String",
            "impact_id" => "String",
            "include" => "Array<IncidentImpactRelatedObject>",
            "body" => "IncidentImpactPatchRequest",
    },
    "v2.CreateOnCallPageFromIncident" => {
            "incident_id" => "String",
            "body" => "IncidentCreateOnCallPageRequest",
    },
    "v2.LinkPageToIncident" => {
            "incident_id" => "String",
            "body" => "IncidentOnCallPageLinkRequest",
    },
    "v2.ListIncidentIntegrations" => {
            "incident_id" => "String",
    },
    "v2.CreateIncidentIntegration" => {
            "incident_id" => "String",
            "body" => "IncidentIntegrationMetadataCreateRequest",
    },
    "v2.DeleteIncidentIntegration" => {
            "incident_id" => "String",
            "integration_metadata_id" => "String",
    },
    "v2.GetIncidentIntegration" => {
            "incident_id" => "String",
            "integration_metadata_id" => "String",
    },
    "v2.UpdateIncidentIntegration" => {
            "incident_id" => "String",
            "integration_metadata_id" => "String",
            "body" => "IncidentIntegrationMetadataPatchRequest",
    },
    "v2.ListIncidentTodos" => {
            "incident_id" => "String",
    },
    "v2.CreateIncidentTodo" => {
            "incident_id" => "String",
            "body" => "IncidentTodoCreateRequest",
    },
    "v2.DeleteIncidentTodo" => {
            "incident_id" => "String",
            "todo_id" => "String",
    },
    "v2.GetIncidentTodo" => {
            "incident_id" => "String",
            "todo_id" => "String",
    },
    "v2.UpdateIncidentTodo" => {
            "incident_id" => "String",
            "todo_id" => "String",
            "body" => "IncidentTodoPatchRequest",
    },
    "v2.ListIncidentResponders" => {
            "incident_id" => "String",
            "include" => "Array<IncidentResponderRelatedObject>",
            "page_limit" => "Integer",
            "page_offset" => "Integer",
    },
    "v2.CreateIncidentResponder" => {
            "incident_id" => "String",
            "body" => "IncidentResponderRequest",
    },
    "v2.DeleteIncidentResponder" => {
            "incident_id" => "String",
            "responder_id" => "UUID",
    },
    "v2.GetIncidentResponder" => {
            "incident_id" => "String",
            "responder_id" => "UUID",
    },
    "v2.CreateIncidentServiceNowRecord" => {
            "incident_id" => "String",
            "body" => "IncidentServiceNowRecordRequest",
    },
    "v2.ListTimestampOverrides" => {
            "incident_id" => "String",
    },
    "v2.CreateTimestampOverride" => {
            "incident_id" => "String",
            "body" => "IncidentTimestampOverrideRequest",
    },
    "v2.DeleteTimestampOverride" => {
            "incident_id" => "String",
            "id" => "UUID",
    },
    "v2.UpdateTimestampOverride" => {
            "incident_id" => "String",
            "id" => "UUID",
            "body" => "IncidentTimestampOverridePatchRequest",
    },
    "v2.CreateAnthropicUsageAndCostsIntegrationAccount" => {
            "body" => "AnthropicUsageAndCostsIntegrationAccountCreateRequest",
    },
    "v2.DeleteAnthropicUsageAndCostsIntegrationAccount" => {
            "account_id" => "String",
    },
    "v2.GetAnthropicUsageAndCostsIntegrationAccount" => {
            "account_id" => "String",
    },
    "v2.UpdateAnthropicUsageAndCostsIntegrationAccount" => {
            "account_id" => "String",
            "body" => "AnthropicUsageAndCostsIntegrationAccountUpdateRequest",
    },
    "v2.CreateAzureOpenAIIntegrationAccount" => {
            "body" => "AzureOpenAIIntegrationAccountCreateRequest",
    },
    "v2.DeleteAzureOpenAIIntegrationAccount" => {
            "account_id" => "String",
    },
    "v2.GetAzureOpenAIIntegrationAccount" => {
            "account_id" => "String",
    },
    "v2.UpdateAzureOpenAIIntegrationAccount" => {
            "account_id" => "String",
            "body" => "AzureOpenAIIntegrationAccountUpdateRequest",
    },
    "v2.CreateChatGPTEnterpriseIntegrationAccount" => {
            "body" => "ChatGPTEnterpriseIntegrationAccountCreateRequest",
    },
    "v2.DeleteChatGPTEnterpriseIntegrationAccount" => {
            "account_id" => "String",
    },
    "v2.GetChatGPTEnterpriseIntegrationAccount" => {
            "account_id" => "String",
    },
    "v2.UpdateChatGPTEnterpriseIntegrationAccount" => {
            "account_id" => "String",
            "body" => "ChatGPTEnterpriseIntegrationAccountUpdateRequest",
    },
    "v2.CreateClaudeComplianceIntegrationAccount" => {
            "body" => "ClaudeComplianceIntegrationAccountCreateRequest",
    },
    "v2.DeleteClaudeComplianceIntegrationAccount" => {
            "account_id" => "String",
    },
    "v2.GetClaudeComplianceIntegrationAccount" => {
            "account_id" => "String",
    },
    "v2.UpdateClaudeComplianceIntegrationAccount" => {
            "account_id" => "String",
            "body" => "ClaudeComplianceIntegrationAccountUpdateRequest",
    },
    "v2.CreateCoreWeaveCloudIntegrationAccount" => {
            "body" => "CoreWeaveCloudIntegrationAccountCreateRequest",
    },
    "v2.DeleteCoreWeaveCloudIntegrationAccount" => {
            "account_id" => "String",
    },
    "v2.GetCoreWeaveCloudIntegrationAccount" => {
            "account_id" => "String",
    },
    "v2.UpdateCoreWeaveCloudIntegrationAccount" => {
            "account_id" => "String",
            "body" => "CoreWeaveCloudIntegrationAccountUpdateRequest",
    },
    "v2.CreateDatabricksIntegrationAccount" => {
            "body" => "DatabricksIntegrationAccountCreateRequest",
    },
    "v2.DeleteDatabricksIntegrationAccount" => {
            "account_id" => "String",
    },
    "v2.GetDatabricksIntegrationAccount" => {
            "account_id" => "String",
    },
    "v2.UpdateDatabricksIntegrationAccount" => {
            "account_id" => "String",
            "body" => "DatabricksIntegrationAccountUpdateRequest",
    },
    "v2.CreateElasticCloudIntegrationAccount" => {
            "body" => "ElasticCloudIntegrationAccountCreateRequest",
    },
    "v2.DeleteElasticCloudIntegrationAccount" => {
            "account_id" => "String",
    },
    "v2.GetElasticCloudIntegrationAccount" => {
            "account_id" => "String",
    },
    "v2.UpdateElasticCloudIntegrationAccount" => {
            "account_id" => "String",
            "body" => "ElasticCloudIntegrationAccountUpdateRequest",
    },
    "v2.CreateGitHubCostsIntegrationAccount" => {
            "body" => "GitHubCostsIntegrationAccountCreateRequest",
    },
    "v2.DeleteGitHubCostsIntegrationAccount" => {
            "account_id" => "String",
    },
    "v2.GetGitHubCostsIntegrationAccount" => {
            "account_id" => "String",
    },
    "v2.UpdateGitHubCostsIntegrationAccount" => {
            "account_id" => "String",
            "body" => "GitHubCostsIntegrationAccountUpdateRequest",
    },
    "v2.CreateNebiusCloudIntegrationAccount" => {
            "body" => "NebiusCloudIntegrationAccountCreateRequest",
    },
    "v2.DeleteNebiusCloudIntegrationAccount" => {
            "account_id" => "String",
    },
    "v2.GetNebiusCloudIntegrationAccount" => {
            "account_id" => "String",
    },
    "v2.UpdateNebiusCloudIntegrationAccount" => {
            "account_id" => "String",
            "body" => "NebiusCloudIntegrationAccountUpdateRequest",
    },
    "v2.CreateOpenAIAuditLogsIntegrationAccount" => {
            "body" => "OpenAIAuditLogsIntegrationAccountCreateRequest",
    },
    "v2.DeleteOpenAIAuditLogsIntegrationAccount" => {
            "account_id" => "String",
    },
    "v2.GetOpenAIAuditLogsIntegrationAccount" => {
            "account_id" => "String",
    },
    "v2.UpdateOpenAIAuditLogsIntegrationAccount" => {
            "account_id" => "String",
            "body" => "OpenAIAuditLogsIntegrationAccountUpdateRequest",
    },
    "v2.CreateOpenAICodexIntegrationAccount" => {
            "body" => "OpenAICodexIntegrationAccountCreateRequest",
    },
    "v2.DeleteOpenAICodexIntegrationAccount" => {
            "account_id" => "String",
    },
    "v2.GetOpenAICodexIntegrationAccount" => {
            "account_id" => "String",
    },
    "v2.UpdateOpenAICodexIntegrationAccount" => {
            "account_id" => "String",
            "body" => "OpenAICodexIntegrationAccountUpdateRequest",
    },
    "v2.CreateOpenAIComplianceIntegrationAccount" => {
            "body" => "OpenAIComplianceIntegrationAccountCreateRequest",
    },
    "v2.DeleteOpenAIComplianceIntegrationAccount" => {
            "account_id" => "String",
    },
    "v2.GetOpenAIComplianceIntegrationAccount" => {
            "account_id" => "String",
    },
    "v2.UpdateOpenAIComplianceIntegrationAccount" => {
            "account_id" => "String",
            "body" => "OpenAIComplianceIntegrationAccountUpdateRequest",
    },
    "v2.CreateOpenAIModelInferenceIntegrationAccount" => {
            "body" => "OpenAIModelInferenceIntegrationAccountCreateRequest",
    },
    "v2.DeleteOpenAIModelInferenceIntegrationAccount" => {
            "account_id" => "String",
    },
    "v2.GetOpenAIModelInferenceIntegrationAccount" => {
            "account_id" => "String",
    },
    "v2.UpdateOpenAIModelInferenceIntegrationAccount" => {
            "account_id" => "String",
            "body" => "OpenAIModelInferenceIntegrationAccountUpdateRequest",
    },
    "v2.CreateOpenAIUsageAndCostsIntegrationAccount" => {
            "body" => "OpenAIUsageAndCostsIntegrationAccountCreateRequest",
    },
    "v2.DeleteOpenAIUsageAndCostsIntegrationAccount" => {
            "account_id" => "String",
    },
    "v2.GetOpenAIUsageAndCostsIntegrationAccount" => {
            "account_id" => "String",
    },
    "v2.UpdateOpenAIUsageAndCostsIntegrationAccount" => {
            "account_id" => "String",
            "body" => "OpenAIUsageAndCostsIntegrationAccountUpdateRequest",
    },
    "v2.CreateSnowflakeIntegrationAccount" => {
            "body" => "SnowflakeIntegrationAccountCreateRequest",
    },
    "v2.DeleteSnowflakeIntegrationAccount" => {
            "account_id" => "String",
    },
    "v2.GetSnowflakeIntegrationAccount" => {
            "account_id" => "String",
    },
    "v2.UpdateSnowflakeIntegrationAccount" => {
            "account_id" => "String",
            "body" => "SnowflakeIntegrationAccountUpdateRequest",
    },
    "v2.CreateTemporalCloudOpenMetricsIntegrationAccount" => {
            "body" => "TemporalCloudOpenMetricsIntegrationAccountCreateRequest",
    },
    "v2.DeleteTemporalCloudOpenMetricsIntegrationAccount" => {
            "account_id" => "String",
    },
    "v2.GetTemporalCloudOpenMetricsIntegrationAccount" => {
            "account_id" => "String",
    },
    "v2.UpdateTemporalCloudOpenMetricsIntegrationAccount" => {
            "account_id" => "String",
            "body" => "TemporalCloudOpenMetricsIntegrationAccountUpdateRequest",
    },
    "v2.CreateTwilioIntegrationAccount" => {
            "body" => "TwilioIntegrationAccountCreateRequest",
    },
    "v2.DeleteTwilioIntegrationAccount" => {
            "account_id" => "String",
    },
    "v2.GetTwilioIntegrationAccount" => {
            "account_id" => "String",
    },
    "v2.UpdateTwilioIntegrationAccount" => {
            "account_id" => "String",
            "body" => "TwilioIntegrationAccountUpdateRequest",
    },
    "v2.ListAWSAccounts" => {
            "aws_account_id" => "String",
    },
    "v2.CreateAWSAccount" => {
            "body" => "AWSAccountCreateRequest",
    },
    "v2.DeleteAWSAccount" => {
            "aws_account_config_id" => "String",
    },
    "v2.GetAWSAccount" => {
            "aws_account_config_id" => "String",
    },
    "v2.UpdateAWSAccount" => {
            "aws_account_config_id" => "String",
            "body" => "AWSAccountUpdateRequest",
    },
    "v2.DeleteAWSAccountCCMConfig" => {
            "aws_account_config_id" => "String",
    },
    "v2.GetAWSAccountCCMConfig" => {
            "aws_account_config_id" => "String",
    },
    "v2.UpdateAWSAccountCCMConfig" => {
            "aws_account_config_id" => "String",
            "body" => "AWSCcmConfigRequest",
    },
    "v2.CreateAWSAccountCCMConfig" => {
            "aws_account_config_id" => "String",
            "body" => "AWSCcmConfigRequest",
    },
    "v2.GetAWSMetricNameFilterPreview" => {
            "aws_account_config_id" => "String",
    },
    "v2.PreviewAWSMetricNameFilter" => {
            "aws_account_config_id" => "String",
            "body" => "AWSMetricNameFilterPreviewRequest",
    },
    "v2.DeleteAWSEventBridgeSource" => {
            "body" => "AWSEventBridgeDeleteRequest",
    },
    "v2.CreateAWSEventBridgeSource" => {
            "body" => "AWSEventBridgeCreateRequest",
    },
    "v2.ValidateAWSCCMConfig" => {
            "body" => "AWSCcmConfigValidationRequest",
    },
    "v2.ValidateAWSManagedPolicy" => {
            "body" => "AWSManagedPolicyValidationRequest",
    },
    "v2.CreateGCPSTSAccount" => {
            "body" => "GCPSTSServiceAccountCreateRequest",
    },
    "v2.DeleteGCPSTSAccount" => {
            "account_id" => "String",
    },
    "v2.UpdateGCPSTSAccount" => {
            "account_id" => "String",
            "body" => "GCPSTSServiceAccountUpdateRequest",
    },
    "v2.MakeGCPSTSDelegate" => {
            "body" => "Object",
    },
    "v2.GetSpaceByDisplayName" => {
            "domain_name" => "String",
            "space_display_name" => "String",
    },
    "v2.DeleteGoogleChatOrganization" => {
            "organization_binding_id" => "String",
    },
    "v2.GetGoogleChatOrganization" => {
            "organization_binding_id" => "String",
    },
    "v2.DeleteGoogleChatDelegatedUser" => {
            "organization_binding_id" => "String",
    },
    "v2.GetGoogleChatDelegatedUser" => {
            "organization_binding_id" => "String",
    },
    "v2.ListOrganizationHandles" => {
            "organization_binding_id" => "String",
    },
    "v2.CreateOrganizationHandle" => {
            "organization_binding_id" => "String",
            "body" => "GoogleChatCreateOrganizationHandleRequest",
    },
    "v2.DeleteOrganizationHandle" => {
            "organization_binding_id" => "String",
            "handle_id" => "String",
    },
    "v2.GetOrganizationHandle" => {
            "organization_binding_id" => "String",
            "handle_id" => "String",
    },
    "v2.UpdateOrganizationHandle" => {
            "organization_binding_id" => "String",
            "handle_id" => "String",
            "body" => "GoogleChatUpdateOrganizationHandleRequest",
    },
    "v2.ListGoogleChatTargetAudiences" => {
            "organization_binding_id" => "String",
    },
    "v2.CreateGoogleChatTargetAudience" => {
            "organization_binding_id" => "String",
            "body" => "GoogleChatTargetAudienceCreateRequest",
    },
    "v2.DeleteGoogleChatTargetAudience" => {
            "organization_binding_id" => "String",
            "target_audience_id" => "String",
    },
    "v2.GetGoogleChatTargetAudience" => {
            "organization_binding_id" => "String",
            "target_audience_id" => "String",
    },
    "v2.UpdateGoogleChatTargetAudience" => {
            "organization_binding_id" => "String",
            "target_audience_id" => "String",
            "body" => "GoogleChatTargetAudienceUpdateRequest",
    },
    "v2.DeleteJiraAccount" => {
            "account_id" => "UUID",
    },
    "v2.CreateJiraIssueTemplate" => {
            "body" => "JiraIssueTemplateCreateRequest",
    },
    "v2.DeleteJiraIssueTemplate" => {
            "issue_template_id" => "UUID",
    },
    "v2.GetJiraIssueTemplate" => {
            "issue_template_id" => "UUID",
    },
    "v2.UpdateJiraIssueTemplate" => {
            "issue_template_id" => "UUID",
            "body" => "JiraIssueTemplateUpdateRequest",
    },
    "v2.GetChannelByName" => {
            "tenant_name" => "String",
            "team_name" => "String",
            "channel_name" => "String",
    },
    "v2.ListTenantBasedHandles" => {
            "tenant_id" => "String",
            "name" => "String",
    },
    "v2.CreateTenantBasedHandle" => {
            "body" => "MicrosoftTeamsCreateTenantBasedHandleRequest",
    },
    "v2.DeleteTenantBasedHandle" => {
            "handle_id" => "String",
    },
    "v2.GetTenantBasedHandle" => {
            "handle_id" => "String",
    },
    "v2.UpdateTenantBasedHandle" => {
            "handle_id" => "String",
            "body" => "MicrosoftTeamsUpdateTenantBasedHandleRequest",
    },
    "v2.DeleteMSTeamsUserBinding" => {
            "tenant_id" => "String",
    },
    "v2.ListWorkflowsWebhookHandles" => {
            "name" => "String",
    },
    "v2.CreateWorkflowsWebhookHandle" => {
            "body" => "MicrosoftTeamsCreateWorkflowsWebhookHandleRequest",
    },
    "v2.DeleteWorkflowsWebhookHandle" => {
            "handle_id" => "String",
    },
    "v2.GetWorkflowsWebhookHandle" => {
            "handle_id" => "String",
    },
    "v2.UpdateWorkflowsWebhookHandle" => {
            "handle_id" => "String",
            "body" => "MicrosoftTeamsUpdateWorkflowsWebhookHandleRequest",
    },
    "v2.ListTenancyProducts" => {
            "product_keys" => "String",
    },
    "v2.CreateTenancyConfig" => {
            "body" => "CreateTenancyConfigRequest",
    },
    "v2.DeleteTenancyConfig" => {
            "tenancy_ocid" => "String",
    },
    "v2.GetTenancyConfig" => {
            "tenancy_ocid" => "String",
    },
    "v2.UpdateTenancyConfig" => {
            "tenancy_ocid" => "String",
            "body" => "UpdateTenancyConfigRequest",
    },
    "v2.CreateOpsgenieAccount" => {
            "body" => "OpsgenieAccountCreateRequest",
    },
    "v2.DeleteOpsgenieAccount" => {
            "account_id" => "String",
    },
    "v2.UpdateOpsgenieAccount" => {
            "account_id" => "String",
            "body" => "OpsgenieAccountUpdateRequest",
    },
    "v2.CreateOpsgenieService" => {
            "body" => "OpsgenieServiceCreateRequest",
    },
    "v2.DeleteOpsgenieService" => {
            "integration_service_id" => "String",
    },
    "v2.GetOpsgenieService" => {
            "integration_service_id" => "String",
    },
    "v2.UpdateOpsgenieService" => {
            "integration_service_id" => "String",
            "body" => "OpsgenieServiceUpdateRequest",
    },
    "v2.ListServiceNowAssignmentGroups" => {
            "instance_id" => "UUID",
    },
    "v2.ListServiceNowBusinessServices" => {
            "instance_id" => "UUID",
    },
    "v2.CreateServiceNowTemplate" => {
            "body" => "ServiceNowTemplateCreateRequest",
    },
    "v2.DeleteServiceNowTemplate" => {
            "template_id" => "UUID",
    },
    "v2.GetServiceNowTemplate" => {
            "template_id" => "UUID",
    },
    "v2.UpdateServiceNowTemplate" => {
            "template_id" => "UUID",
            "body" => "ServiceNowTemplateUpdateRequest",
    },
    "v2.ListServiceNowUsers" => {
            "instance_id" => "UUID",
    },
    "v2.ListSlackUserBindings" => {
            "user_uuid" => "UUID",
    },
    "v2.UpdateStatuspageAccount" => {
            "body" => "StatuspageAccountUpdateRequest",
    },
    "v2.CreateStatuspageAccount" => {
            "body" => "StatuspageAccountCreateRequest",
    },
    "v2.CreateStatuspageUrlSetting" => {
            "body" => "StatuspageUrlSettingCreateRequest",
    },
    "v2.DeleteStatuspageUrlSetting" => {
            "statuspage_url_setting_id" => "String",
    },
    "v2.UpdateStatuspageUrlSetting" => {
            "statuspage_url_setting_id" => "String",
            "body" => "StatuspageUrlSettingUpdateRequest",
    },
    "v2.GetAllAuthMethods" => {
            "include" => "WebhooksAuthMethodProtocol",
    },
    "v2.CreateOAuth2ClientCredentials" => {
            "body" => "WebhooksOAuth2ClientCredentialsCreateRequest",
    },
    "v2.DeleteOAuth2ClientCredentials" => {
            "auth_method_id" => "String",
    },
    "v2.GetOAuth2ClientCredentials" => {
            "auth_method_id" => "String",
    },
    "v2.UpdateOAuth2ClientCredentials" => {
            "auth_method_id" => "String",
            "body" => "WebhooksOAuth2ClientCredentialsUpdateRequest",
    },
    "v2.CreateCloudflareAccount" => {
            "body" => "CloudflareAccountCreateRequest",
    },
    "v2.DeleteCloudflareAccount" => {
            "account_id" => "String",
    },
    "v2.GetCloudflareAccount" => {
            "account_id" => "String",
    },
    "v2.UpdateCloudflareAccount" => {
            "account_id" => "String",
            "body" => "CloudflareAccountUpdateRequest",
    },
    "v2.CreateConfluentAccount" => {
            "body" => "ConfluentAccountCreateRequest",
    },
    "v2.DeleteConfluentAccount" => {
            "account_id" => "String",
    },
    "v2.GetConfluentAccount" => {
            "account_id" => "String",
    },
    "v2.UpdateConfluentAccount" => {
            "account_id" => "String",
            "body" => "ConfluentAccountUpdateRequest",
    },
    "v2.ListConfluentResource" => {
            "account_id" => "String",
    },
    "v2.CreateConfluentResource" => {
            "account_id" => "String",
            "body" => "ConfluentResourceRequest",
    },
    "v2.DeleteConfluentResource" => {
            "account_id" => "String",
            "resource_id" => "String",
    },
    "v2.GetConfluentResource" => {
            "account_id" => "String",
            "resource_id" => "String",
    },
    "v2.UpdateConfluentResource" => {
            "account_id" => "String",
            "resource_id" => "String",
            "body" => "ConfluentResourceRequest",
    },
    "v2.CreateFastlyAccount" => {
            "body" => "FastlyAccountCreateRequest",
    },
    "v2.DeleteFastlyAccount" => {
            "account_id" => "String",
    },
    "v2.GetFastlyAccount" => {
            "account_id" => "String",
    },
    "v2.UpdateFastlyAccount" => {
            "account_id" => "String",
            "body" => "FastlyAccountUpdateRequest",
    },
    "v2.ListFastlyServices" => {
            "account_id" => "String",
    },
    "v2.CreateFastlyService" => {
            "account_id" => "String",
            "body" => "FastlyServiceRequest",
    },
    "v2.DeleteFastlyService" => {
            "account_id" => "String",
            "service_id" => "String",
    },
    "v2.GetFastlyService" => {
            "account_id" => "String",
            "service_id" => "String",
    },
    "v2.UpdateFastlyService" => {
            "account_id" => "String",
            "service_id" => "String",
            "body" => "FastlyServiceRequest",
    },
    "v2.CreateOktaAccount" => {
            "body" => "OktaAccountRequest",
    },
    "v2.DeleteOktaAccount" => {
            "account_id" => "String",
    },
    "v2.GetOktaAccount" => {
            "account_id" => "String",
    },
    "v2.UpdateOktaAccount" => {
            "account_id" => "String",
            "body" => "OktaAccountUpdateRequest",
    },
    "v2.UpdateIPAllowlist" => {
            "body" => "IPAllowlistUpdateRequest",
    },
    "v2.GetClusterAutoscalingPeriodicRecommendations" => {
            "cluster_name" => "String",
            "filter_cluster_id" => "String",
    },
    "v2.GetLLMObsAnnotatedInteractionsByTraceIDs" => {
            "content_ids" => "Array<String>",
            "offset" => "Integer",
            "limit" => "Integer",
    },
    "v2.ListLLMObsAnnotationQueues" => {
            "project_id" => "String",
            "queue_ids" => "Array<String>",
    },
    "v2.CreateLLMObsAnnotationQueue" => {
            "body" => "LLMObsAnnotationQueueRequest",
    },
    "v2.DeleteLLMObsAnnotationQueue" => {
            "queue_id" => "String",
    },
    "v2.UpdateLLMObsAnnotationQueue" => {
            "queue_id" => "String",
            "body" => "LLMObsAnnotationQueueUpdateRequest",
    },
    "v2.GetLLMObsAnnotatedInteractions" => {
            "queue_id" => "String",
    },
    "v2.GetLLMObsAnnotatedInteraction" => {
            "queue_id" => "String",
            "interaction_id" => "String",
            "limit" => "Integer",
            "cursor" => "String",
    },
    "v2.UpsertLLMObsAnnotations" => {
            "queue_id" => "String",
            "body" => "LLMObsAnnotationsRequest",
    },
    "v2.DeleteLLMObsAnnotations" => {
            "queue_id" => "String",
            "body" => "LLMObsDeleteAnnotationsRequest",
    },
    "v2.CreateLLMObsAnnotationQueueInteractions" => {
            "queue_id" => "String",
            "body" => "LLMObsAnnotationQueueInteractionsRequest",
    },
    "v2.DeleteLLMObsAnnotationQueueInteractions" => {
            "queue_id" => "String",
            "body" => "LLMObsDeleteAnnotationQueueInteractionsRequest",
    },
    "v2.GetLLMObsAnnotationQueueLabelSchema" => {
            "queue_id" => "String",
    },
    "v2.UpdateLLMObsAnnotationQueueLabelSchema" => {
            "queue_id" => "String",
            "body" => "LLMObsAnnotationQueueLabelSchemaUpdateRequest",
    },
    "v2.DeleteLLMObsCustomEvalConfig" => {
            "eval_name" => "String",
    },
    "v2.GetLLMObsCustomEvalConfig" => {
            "eval_name" => "String",
    },
    "v2.UpdateLLMObsCustomEvalConfig" => {
            "eval_name" => "String",
            "body" => "LLMObsCustomEvalConfigUpdateRequest",
    },
    "v2.AggregateLLMObsExperimentation" => {
            "body" => "LLMObsExperimentationAnalyticsRequest",
    },
    "v2.SearchLLMObsExperimentation" => {
            "body" => "LLMObsExperimentationSearchRequest",
    },
    "v2.SimpleSearchLLMObsExperimentation" => {
            "body" => "LLMObsExperimentationSimpleSearchRequest",
    },
    "v2.ListLLMObsExperiments" => {
            "filter_project_id" => "String",
            "filter_dataset_id" => "String",
            "filter_id" => "String",
            "filter_name" => "String",
            "filter_experiment" => "String",
            "filter_metadata" => "String",
            "filter_parent_experiment_id" => "String",
            "filter_is_deleted" => "Boolean",
            "include_user_data" => "Boolean",
            "include_dataset_names" => "Boolean",
            "page_cursor" => "String",
            "page_limit" => "Integer",
    },
    "v2.CreateLLMObsExperiment" => {
            "body" => "LLMObsExperimentRequest",
    },
    "v2.DeleteLLMObsExperiments" => {
            "body" => "LLMObsDeleteExperimentsRequest",
    },
    "v2.UpdateLLMObsExperiment" => {
            "experiment_id" => "String",
            "body" => "LLMObsExperimentUpdateRequest",
    },
    "v2.ListLLMObsExperimentEventsV1" => {
            "experiment_id" => "String",
    },
    "v2.CreateLLMObsExperimentEvents" => {
            "experiment_id" => "String",
            "body" => "LLMObsExperimentEventsRequest",
    },
    "v2.ListLLMObsIntegrationAccounts" => {
            "integration" => "LLMObsIntegrationName",
    },
    "v2.CreateLLMObsIntegrationInference" => {
            "integration" => "LLMObsIntegrationName",
            "account_id" => "String",
            "body" => "LLMObsIntegrationInferenceRequest",
    },
    "v2.ListLLMObsIntegrationModels" => {
            "integration" => "LLMObsIntegrationName",
            "account_id" => "String",
    },
    "v2.ListLLMObsProjects" => {
            "filter_id" => "String",
            "filter_name" => "String",
            "page_cursor" => "String",
            "page_limit" => "Integer",
    },
    "v2.CreateLLMObsProject" => {
            "body" => "LLMObsProjectRequest",
    },
    "v2.DeleteLLMObsProjects" => {
            "body" => "LLMObsDeleteProjectsRequest",
    },
    "v2.UpdateLLMObsProject" => {
            "project_id" => "String",
            "body" => "LLMObsProjectUpdateRequest",
    },
    "v2.ListLLMObsPrompts" => {
            "filter_prompt_id" => "String",
    },
    "v2.CreateLLMObsPrompt" => {
            "body" => "LLMObsCreatePromptRequest",
    },
    "v2.DeleteLLMObsPrompt" => {
            "prompt_id" => "String",
    },
    "v2.GetLLMObsPrompt" => {
            "prompt_id" => "String",
            "label" => "String",
    },
    "v2.UpdateLLMObsPrompt" => {
            "prompt_id" => "String",
            "body" => "LLMObsUpdatePromptRequest",
    },
    "v2.ListLLMObsPromptVersions" => {
            "prompt_id" => "String",
    },
    "v2.CreateLLMObsPromptVersion" => {
            "prompt_id" => "String",
            "body" => "LLMObsCreatePromptVersionRequest",
    },
    "v2.GetLLMObsPromptVersion" => {
            "prompt_id" => "String",
            "version" => "Integer",
    },
    "v2.UpdateLLMObsPromptVersion" => {
            "prompt_id" => "String",
            "version" => "Integer",
            "body" => "LLMObsUpdatePromptVersionRequest",
    },
    "v2.ListLLMObsSpans" => {
            "filter_from" => "String",
            "filter_to" => "String",
            "filter_query" => "String",
            "filter_span_id" => "String",
            "filter_trace_id" => "String",
            "filter_span_kind" => "String",
            "filter_span_name" => "String",
            "filter_ml_app" => "String",
            "page_limit" => "Integer",
            "page_cursor" => "String",
            "sort" => "String",
            "include_attachments" => "Boolean",
    },
    "v2.SearchLLMObsSpans" => {
            "body" => "LLMObsSearchSpansRequest",
    },
    "v2.ListLLMObsPatternsClusteredPoints" => {
            "topic_id" => "String",
            "page_size" => "Integer",
            "page_token" => "String",
    },
    "v2.UpsertLLMObsPatternsConfig" => {
            "body" => "LLMObsPatternsConfigUpsertRequest",
    },
    "v2.DeleteLLMObsPatternsConfig" => {
            "config_id" => "String",
    },
    "v2.ListLLMObsPatternsRuns" => {
            "config_id" => "String",
    },
    "v2.TriggerLLMObsPatterns" => {
            "body" => "LLMObsPatternsTriggerRequest",
    },
    "v2.GetLLMObsPatternsRunStatus" => {
            "config_id" => "String",
    },
    "v2.ListLLMObsPatternsTopics" => {
            "config_id" => "String",
            "run_id" => "String",
    },
    "v2.ListLLMObsPatternsTopicsWithClusteredPoints" => {
            "config_id" => "String",
            "run_id" => "String",
            "include_metrics" => "Boolean",
    },
    "v2.ListLLMObsDatasets" => {
            "project_id" => "String",
            "filter_name" => "String",
            "filter_id" => "String",
            "page_cursor" => "String",
            "page_limit" => "Integer",
    },
    "v2.CreateLLMObsDataset" => {
            "project_id" => "String",
            "body" => "LLMObsDatasetRequest",
    },
    "v2.DeleteLLMObsDatasets" => {
            "project_id" => "String",
            "body" => "LLMObsDeleteDatasetsRequest",
    },
    "v2.UpdateLLMObsDataset" => {
            "project_id" => "String",
            "dataset_id" => "String",
            "body" => "LLMObsDatasetUpdateRequest",
    },
    "v2.BatchUpdateLLMObsDataset" => {
            "project_id" => "String",
            "dataset_id" => "String",
            "body" => "LLMObsDatasetBatchUpdateRequest",
    },
    "v2.CloneLLMObsDataset" => {
            "project_id" => "String",
            "dataset_id" => "String",
            "body" => "LLMObsDatasetCloneRequest",
    },
    "v2.GetLLMObsDatasetDraftState" => {
            "project_id" => "String",
            "dataset_id" => "String",
    },
    "v2.LockLLMObsDatasetDraftState" => {
            "project_id" => "String",
            "dataset_id" => "String",
    },
    "v2.UnlockLLMObsDatasetDraftState" => {
            "project_id" => "String",
            "dataset_id" => "String",
    },
    "v2.ExportLLMObsDataset" => {
            "project_id" => "String",
            "dataset_id" => "String",
            "format" => "LLMObsDatasetExportFormat",
            "version" => "Integer",
    },
    "v2.ListLLMObsDatasetRecords" => {
            "project_id" => "String",
            "dataset_id" => "String",
            "filter_version" => "Integer",
            "page_cursor" => "String",
            "page_limit" => "Integer",
    },
    "v2.UpdateLLMObsDatasetRecords" => {
            "project_id" => "String",
            "dataset_id" => "String",
            "body" => "LLMObsDatasetRecordsUpdateRequest",
    },
    "v2.CreateLLMObsDatasetRecords" => {
            "project_id" => "String",
            "dataset_id" => "String",
            "body" => "LLMObsDatasetRecordsRequest",
    },
    "v2.DeleteLLMObsDatasetRecords" => {
            "project_id" => "String",
            "dataset_id" => "String",
            "body" => "LLMObsDeleteDatasetRecordsRequest",
    },
    "v2.RestoreLLMObsDatasetVersion" => {
            "project_id" => "String",
            "dataset_id" => "String",
            "body" => "LLMObsDatasetRestoreVersionRequest",
    },
    "v2.ListLLMObsDatasetVersions" => {
            "project_id" => "String",
            "dataset_id" => "String",
    },
    "v2.ListLLMObsExperimentEventsV2" => {
            "experiment_id" => "String",
    },
    "v2.UploadLLMObsDatasetRecordsFile" => {
            "project_id" => "String",
            "dataset_id" => "String",
            "deduplicate" => "Boolean",
            "overwrite" => "Boolean",
            "tags" => "Array<String>",
            "include_user_data" => "Boolean",
            "file" => "File",
    },
    "v2.ListLLMObsExperimentEvents" => {
            "experiment_id" => "String",
            "page_limit" => "Integer",
            "page_cursor" => "String",
    },
    "v2.SubmitLog" => {
            "content_encoding" => "ContentEncoding",
            "ddtags" => "String",
            "body" => "Array<HTTPLogItem>",
    },
    "v2.AggregateLogs" => {
            "body" => "LogsAggregateRequest",
    },
    "v2.ListLogsGet" => {
            "filter_query" => "String",
            "filter_indexes" => "Array<String>",
            "filter_from" => "Time",
            "filter_to" => "Time",
            "filter_storage_tier" => "LogsStorageTier",
            "sort" => "LogsSort",
            "page_cursor" => "String",
            "page_limit" => "Integer",
    },
    "v2.ListLogs" => {
            "body" => "LogsListRequest",
    },
    "v2.CreateArchiveSearch" => {
            "body" => "ArchiveSearchCreateRequest",
    },
    "v2.GetArchiveSearch" => {
            "archive_search_id" => "String",
    },
    "v2.RehydrateArchiveSearch" => {
            "archive_search_id" => "String",
            "body" => "ArchiveSearchRehydrateRequest",
    },
    "v2.CancelArchiveSearch" => {
            "archive_search_id" => "String",
    },
    "v2.UpdateLogsArchiveOrder" => {
            "body" => "LogsArchiveOrder",
    },
    "v2.CreateLogsArchive" => {
            "body" => "LogsArchiveCreateRequest",
    },
    "v2.DeleteLogsArchive" => {
            "archive_id" => "String",
    },
    "v2.GetLogsArchive" => {
            "archive_id" => "String",
    },
    "v2.UpdateLogsArchive" => {
            "archive_id" => "String",
            "body" => "LogsArchiveCreateRequest",
    },
    "v2.RemoveRoleFromArchive" => {
            "archive_id" => "String",
            "body" => "RelationshipToRole",
    },
    "v2.ListArchiveReadRoles" => {
            "archive_id" => "String",
    },
    "v2.AddReadRoleToArchive" => {
            "archive_id" => "String",
            "body" => "RelationshipToRole",
    },
    "v2.CreateLogsCustomDestination" => {
            "body" => "CustomDestinationCreateRequest",
    },
    "v2.DeleteLogsCustomDestination" => {
            "custom_destination_id" => "String",
    },
    "v2.GetLogsCustomDestination" => {
            "custom_destination_id" => "String",
    },
    "v2.UpdateLogsCustomDestination" => {
            "custom_destination_id" => "String",
            "body" => "CustomDestinationUpdateRequest",
    },
    "v2.CreateLogsMetric" => {
            "body" => "LogsMetricCreateRequest",
    },
    "v2.DeleteLogsMetric" => {
            "metric_id" => "String",
    },
    "v2.GetLogsMetric" => {
            "metric_id" => "String",
    },
    "v2.UpdateLogsMetric" => {
            "metric_id" => "String",
            "body" => "LogsMetricUpdateRequest",
    },
    "v2.ListRestrictionQueries" => {
            "page_size" => "Integer",
            "page_number" => "Integer",
    },
    "v2.CreateRestrictionQuery" => {
            "body" => "RestrictionQueryCreatePayload",
    },
    "v2.GetRoleRestrictionQuery" => {
            "role_id" => "String",
    },
    "v2.ListUserRestrictionQueries" => {
            "user_id" => "String",
    },
    "v2.DeleteRestrictionQuery" => {
            "restriction_query_id" => "String",
    },
    "v2.GetRestrictionQuery" => {
            "restriction_query_id" => "String",
    },
    "v2.UpdateRestrictionQuery" => {
            "restriction_query_id" => "String",
            "body" => "RestrictionQueryUpdatePayload",
    },
    "v2.ReplaceRestrictionQuery" => {
            "restriction_query_id" => "String",
            "body" => "RestrictionQueryUpdatePayload",
    },
    "v2.RemoveRoleFromRestrictionQuery" => {
            "restriction_query_id" => "String",
            "body" => "RelationshipToRole",
    },
    "v2.ListRestrictionQueryRoles" => {
            "restriction_query_id" => "String",
            "page_size" => "Integer",
            "page_number" => "Integer",
    },
    "v2.AddRoleToRestrictionQuery" => {
            "restriction_query_id" => "String",
            "body" => "RelationshipToRole",
    },
    "v2.ListTagConfigurations" => {
            "filter_configured" => "Boolean",
            "filter_is_configurable" => "Boolean",
            "filter_is_custom" => "Boolean",
            "filter_tags_configured" => "String",
            "filter_metric_type" => "MetricTagConfigurationMetricTypeCategory",
            "filter_include_percentiles" => "Boolean",
            "filter_queried" => "Boolean",
            "filter_queried_window_seconds" => "Integer",
            "filter_tags" => "String",
            "filter_related_assets" => "Boolean",
            "filter_metrics_id" => "String",
            "filter_historical_metrics" => "Boolean",
            "include" => "String",
            "sort" => "String",
            "window_seconds" => "Integer",
            "page_size" => "Integer",
            "page_cursor" => "String",
    },
    "v2.CreateDerivedMetric" => {
            "body" => "DerivedMetricCreateRequest",
    },
    "v2.DeleteDerivedMetric" => {
            "metric_name" => "String",
    },
    "v2.GetDerivedMetric" => {
            "metric_name" => "String",
    },
    "v2.UpdateDerivedMetric" => {
            "metric_name" => "String",
            "body" => "DerivedMetricCreateRequest",
    },
    "v2.CreateHistoricalMetricsConfiguration" => {
            "body" => "HistoricalMetricsConfigurationCreateRequest",
    },
    "v2.DeleteHistoricalMetricsConfiguration" => {
            "metric_name" => "String",
    },
    "v2.GetHistoricalMetricsConfiguration" => {
            "metric_name" => "String",
    },
    "v2.ListTagIndexingRuleExemptions" => {
            "filter_metric_prefix" => "String",
            "filter_safe" => "Boolean",
            "filter_tag_indexing_rule_id" => "UUID",
            "sort" => "TagIndexingRuleExemptionSort",
            "page_size" => "Integer",
            "page_cursor" => "String",
    },
    "v2.ListMetricMetadata" => {
            "filter_metric_name" => "String",
    },
    "v2.ListMetricTagAggregationEstimates" => {
            "filter_metric_name" => "String",
    },
    "v2.CreateTagAggregationRule" => {
            "body" => "MetricTagAggregationRuleCreateRequest",
    },
    "v2.DeleteTagAggregationRule" => {
            "id" => "String",
    },
    "v2.GetTagAggregationRule" => {
            "id" => "String",
            "page_offset" => "Integer",
            "page_limit" => "Integer",
            "filter_search" => "String",
    },
    "v2.UpdateTagAggregationRule" => {
            "id" => "String",
            "body" => "MetricTagAggregationRuleUpdateRequest",
    },
    "v2.ListTagIndexingRules" => {
            "page_limit" => "Integer",
            "page_offset" => "Integer",
            "search" => "String",
    },
    "v2.CreateTagIndexingRule" => {
            "body" => "TagIndexingRuleCreateRequest",
    },
    "v2.ReorderTagIndexingRules" => {
            "body" => "TagIndexingRuleOrderRequest",
    },
    "v2.DeleteTagIndexingRule" => {
            "id" => "String",
    },
    "v2.GetTagIndexingRule" => {
            "id" => "String",
    },
    "v2.UpdateTagIndexingRule" => {
            "id" => "String",
            "body" => "TagIndexingRuleUpdateRequest",
    },
    "v2.ListActiveMetricConfigurations" => {
            "metric_name" => "String",
            "window_seconds" => "Integer",
    },
    "v2.ListTagsByMetricName" => {
            "metric_name" => "String",
            "window_seconds" => "Integer",
            "filter_tags" => "String",
            "filter_match" => "String",
            "filter_include_tag_values" => "Boolean",
            "filter_allow_partial" => "Boolean",
            "page_limit" => "Integer",
    },
    "v2.ListMetricAssets" => {
            "metric_name" => "String",
    },
    "v2.EstimateMetricsOutputSeries" => {
            "metric_name" => "String",
            "filter_groups" => "String",
            "filter_exclude_tags_mode" => "Boolean",
            "filter_hours_ago" => "Integer",
            "filter_num_aggregations" => "Integer",
            "filter_pct" => "Boolean",
            "filter_timespan_h" => "Integer",
    },
    "v2.GetMetricTagCardinalityDetails" => {
            "metric_name" => "String",
    },
    "v2.DeleteTagIndexingRuleExemption" => {
            "metric_name" => "String",
    },
    "v2.GetTagIndexingRuleExemption" => {
            "metric_name" => "String",
    },
    "v2.CreateTagIndexingRuleExemption" => {
            "metric_name" => "String",
            "body" => "TagIndexingRuleExemptionCreateRequest",
    },
    "v2.UpdateTagIndexingRuleExemption" => {
            "metric_name" => "String",
            "body" => "TagIndexingRuleExemptionUpdateRequest",
    },
    "v2.ListTagIndexingRulesForMetric" => {
            "metric_name" => "String",
    },
    "v2.DeleteTagConfiguration" => {
            "metric_name" => "String",
    },
    "v2.ListTagConfigurationByName" => {
            "metric_name" => "String",
    },
    "v2.UpdateTagConfiguration" => {
            "metric_name" => "String",
            "body" => "MetricTagConfigurationUpdateRequest",
    },
    "v2.CreateTagConfiguration" => {
            "metric_name" => "String",
            "body" => "MetricTagConfigurationCreateRequest",
    },
    "v2.ListVolumesByMetricName" => {
            "metric_name" => "String",
            "window_seconds" => "Integer",
    },
    "v2.QueryScalarData" => {
            "body" => "ScalarFormulaQueryRequest",
    },
    "v2.QueryTimeseriesData" => {
            "body" => "TimeseriesFormulaQueryRequest",
    },
    "v2.SubmitMetrics" => {
            "content_encoding" => "MetricContentEncoding",
            "body" => "MetricPayload",
    },
    "v2.ListAgentFilteringEntries" => {
            "page_offset" => "Integer",
            "page_limit" => "Integer",
            "filter_search" => "String",
            "filter_type" => "MetricAgentFilteringEntryType",
            "sort" => "MetricFilteringEntrySort",
    },
    "v2.ListAgentFilteringRules" => {
            "sort" => "MetricFilteringRuleSort",
            "page_offset" => "Integer",
            "page_limit" => "Integer",
    },
    "v2.CreateAgentFilteringRule" => {
            "body" => "MetricAgentFilteringRuleCreateRequest",
    },
    "v2.DeleteAgentFilteringRule" => {
            "id" => "String",
    },
    "v2.GetAgentFilteringRule" => {
            "id" => "String",
            "page_offset" => "Integer",
            "page_limit" => "Integer",
            "filter_search" => "String",
            "filter_type" => "MetricAgentFilteringEntryType",
            "sort" => "MetricFilteringEntrySort",
    },
    "v2.UpdateAgentFilteringRule" => {
            "id" => "String",
            "body" => "MetricAgentFilteringRuleUpdateRequest",
    },
    "v2.UpdateAgentFilteringRuleEntries" => {
            "id" => "String",
            "body" => "MetricAgentFilteringRuleReplaceRequest",
    },
    "v2.ListFilteringRules" => {
            "sort" => "MetricFilteringRuleSort",
            "page_offset" => "Integer",
            "page_limit" => "Integer",
    },
    "v2.ListServerFilteringEntries" => {
            "page_offset" => "Integer",
            "page_limit" => "Integer",
            "filter_search" => "String",
            "filter_type" => "MetricServerFilteringEntryType",
            "sort" => "MetricFilteringEntrySort",
    },
    "v2.ListServerFilteringRules" => {
            "sort" => "MetricFilteringRuleSort",
            "page_offset" => "Integer",
            "page_limit" => "Integer",
    },
    "v2.CreateServerFilteringRule" => {
            "body" => "MetricServerFilteringRuleCreateRequest",
    },
    "v2.DeleteServerFilteringRule" => {
            "id" => "String",
    },
    "v2.GetServerFilteringRule" => {
            "id" => "String",
            "page_offset" => "Integer",
            "page_limit" => "Integer",
            "filter_search" => "String",
            "filter_type" => "MetricServerFilteringEntryType",
            "sort" => "MetricFilteringEntrySort",
    },
    "v2.UpdateServerFilteringRule" => {
            "id" => "String",
            "body" => "MetricServerFilteringRuleUpdateRequest",
    },
    "v2.UpdateServerFilteringRuleEntries" => {
            "id" => "String",
            "body" => "MetricServerFilteringRuleReplaceRequest",
    },
    "v2.GetModelLabArtifactContent" => {
            "project_id" => "String",
            "artifact_path" => "String",
    },
    "v2.ListModelLabRunFacetKeys" => {
            "filter_project_id" => "Integer",
    },
    "v2.ListModelLabRunFacetValues" => {
            "filter_project_id" => "Integer",
            "facet_type" => "ModelLabFacetType",
            "facet_name" => "String",
    },
    "v2.ListModelLabProjectFacetValues" => {
            "facet_type" => "ModelLabProjectFacetType",
            "facet_name" => "String",
    },
    "v2.ListModelLabProjects" => {
            "filter" => "String",
            "filter_owner_id" => "UUID",
            "filter_tags" => "String",
            "sort" => "String",
            "page_size" => "Integer",
            "page_number" => "Integer",
    },
    "v2.GetModelLabProject" => {
            "project_id" => "Integer",
    },
    "v2.ListModelLabProjectArtifacts" => {
            "project_id" => "Integer",
    },
    "v2.RemoveModelLabProjectOwner" => {
            "project_id" => "Integer",
            "user_id" => "UUID",
    },
    "v2.AddModelLabProjectOwner" => {
            "project_id" => "Integer",
            "user_id" => "UUID",
    },
    "v2.UnstarModelLabProject" => {
            "project_id" => "Integer",
    },
    "v2.StarModelLabProject" => {
            "project_id" => "Integer",
    },
    "v2.ListModelLabRuns" => {
            "filter_id" => "String",
            "filter" => "String",
            "filter_owner_id" => "String",
            "filter_status" => "ModelLabRunStatus",
            "filter_project_id" => "Integer",
            "filter_tags" => "String",
            "filter_params" => "String",
            "filter_parent_run_id" => "String",
            "pinned_first" => "Boolean",
            "include_pinned" => "Boolean",
            "include_descendant_matches" => "Boolean",
            "sort" => "String",
            "page_size" => "Integer",
            "page_number" => "Integer",
    },
    "v2.DeleteModelLabRun" => {
            "run_id" => "Integer",
    },
    "v2.GetModelLabRun" => {
            "run_id" => "Integer",
    },
    "v2.UpdateModelLabRun" => {
            "run_id" => "Integer",
            "body" => "ModelLabRunUpdateRequest",
    },
    "v2.ListModelLabRunArtifacts" => {
            "run_id" => "Integer",
            "path" => "String",
    },
    "v2.UnpinModelLabRun" => {
            "run_id" => "Integer",
    },
    "v2.PinModelLabRun" => {
            "run_id" => "Integer",
    },
    "v2.GetMonitorNotificationRules" => {
            "page" => "Integer",
            "per_page" => "Integer",
            "sort" => "String",
            "filters" => "String",
            "include" => "String",
    },
    "v2.CreateMonitorNotificationRule" => {
            "body" => "MonitorNotificationRuleCreateRequest",
    },
    "v2.DeleteMonitorNotificationRule" => {
            "rule_id" => "String",
    },
    "v2.GetMonitorNotificationRule" => {
            "rule_id" => "String",
            "include" => "String",
    },
    "v2.UpdateMonitorNotificationRule" => {
            "rule_id" => "String",
            "body" => "MonitorNotificationRuleUpdateRequest",
    },
    "v2.CreateMonitorConfigPolicy" => {
            "body" => "MonitorConfigPolicyCreateRequest",
    },
    "v2.DeleteMonitorConfigPolicy" => {
            "policy_id" => "String",
    },
    "v2.GetMonitorConfigPolicy" => {
            "policy_id" => "String",
    },
    "v2.UpdateMonitorConfigPolicy" => {
            "policy_id" => "String",
            "body" => "MonitorConfigPolicyEditRequest",
    },
    "v2.CreateMonitorUserTemplate" => {
            "body" => "MonitorUserTemplateCreateRequest",
    },
    "v2.ValidateMonitorUserTemplate" => {
            "body" => "MonitorUserTemplateCreateRequest",
    },
    "v2.DeleteMonitorUserTemplate" => {
            "template_id" => "String",
    },
    "v2.GetMonitorUserTemplate" => {
            "template_id" => "String",
            "with_all_versions" => "Boolean",
    },
    "v2.UpdateMonitorUserTemplate" => {
            "template_id" => "String",
            "body" => "MonitorUserTemplateUpdateRequest",
    },
    "v2.ValidateExistingMonitorUserTemplate" => {
            "template_id" => "String",
            "body" => "MonitorUserTemplateUpdateRequest",
    },
    "v2.ListDevices" => {
            "page_size" => "Integer",
            "page_number" => "Integer",
            "sort" => "String",
            "filter_tag" => "String",
    },
    "v2.GetDevice" => {
            "device_id" => "String",
    },
    "v2.GetInterfaces" => {
            "device_id" => "String",
            "get_ip_addresses" => "Boolean",
    },
    "v2.ListDeviceUserTags" => {
            "device_id" => "String",
    },
    "v2.UpdateDeviceUserTags" => {
            "device_id" => "String",
            "body" => "ListTagsResponse",
    },
    "v2.ListInterfaceUserTags" => {
            "interface_id" => "String",
    },
    "v2.UpdateInterfaceUserTags" => {
            "interface_id" => "String",
            "body" => "ListInterfaceTagsResponse",
    },
    "v2.GetAggregatedConnections" => {
            "from" => "Integer",
            "to" => "Integer",
            "group_by" => "String",
            "tags" => "String",
            "query" => "String",
            "limit" => "Integer",
    },
    "v2.GetAggregatedDns" => {
            "from" => "Integer",
            "to" => "Integer",
            "group_by" => "String",
            "tags" => "String",
            "query" => "String",
            "limit" => "Integer",
    },
    "v2.DeleteScopesRestriction" => {
            "client_uuid" => "UUID",
    },
    "v2.GetScopesRestriction" => {
            "client_uuid" => "UUID",
    },
    "v2.UpsertScopesRestriction" => {
            "client_uuid" => "UUID",
            "body" => "UpsertOAuthScopesRestrictionRequest",
    },
    "v2.RegisterOAuthClient" => {
            "body" => "OAuthClientRegistrationRequest",
    },
    "v2.ListPipelines" => {
            "page_size" => "Integer",
            "page_number" => "Integer",
    },
    "v2.CreatePipeline" => {
            "body" => "ObservabilityPipelineSpec",
    },
    "v2.ValidatePipeline" => {
            "body" => "ObservabilityPipelineSpec",
    },
    "v2.DeletePipeline" => {
            "pipeline_id" => "String",
    },
    "v2.GetPipeline" => {
            "pipeline_id" => "String",
    },
    "v2.UpdatePipeline" => {
            "pipeline_id" => "String",
            "body" => "ObservabilityPipeline",
    },
    "v2.ListOnCallEscalationPolicies" => {
            "page_size" => "Integer",
            "page_number" => "Integer",
            "filter_query" => "String",
            "filter_team_id" => "String",
            "filter_user_id" => "String",
            "filter_schedule_id" => "String",
            "filter_tags" => "String",
            "filter_tags_any" => "String",
            "include" => "String",
    },
    "v2.CreateOnCallEscalationPolicy" => {
            "include" => "String",
            "body" => "EscalationPolicyCreateRequest",
    },
    "v2.DeleteOnCallEscalationPolicy" => {
            "policy_id" => "String",
    },
    "v2.GetOnCallEscalationPolicy" => {
            "policy_id" => "String",
            "include" => "String",
    },
    "v2.UpdateOnCallEscalationPolicy" => {
            "policy_id" => "String",
            "include" => "String",
            "body" => "EscalationPolicyUpdateRequest",
    },
    "v2.ListOnCallPages" => {
            "page_size" => "Integer",
            "page_number" => "Integer",
            "filter_query" => "String",
            "sort" => "OnCallPagesSort",
    },
    "v2.GetOnCallPage" => {
            "page_id" => "String",
    },
    "v2.CreateOnCallPageComment" => {
            "page_id" => "String",
            "body" => "CreateOnCallPageCommentRequest",
    },
    "v2.ListOnCallSchedules" => {
            "page_size" => "Integer",
            "page_number" => "Integer",
            "filter_query" => "String",
            "include" => "String",
    },
    "v2.CreateOnCallSchedule" => {
            "include" => "String",
            "body" => "ScheduleCreateRequest",
    },
    "v2.DeleteOnCallSchedule" => {
            "schedule_id" => "String",
    },
    "v2.GetOnCallSchedule" => {
            "include" => "String",
            "schedule_id" => "String",
    },
    "v2.UpdateOnCallSchedule" => {
            "include" => "String",
            "schedule_id" => "String",
            "body" => "ScheduleUpdateRequest",
    },
    "v2.GetScheduleOnCallUser" => {
            "include" => "String",
            "schedule_id" => "String",
            "filter_at_ts" => "String",
    },
    "v2.ListScheduleOverrides" => {
            "schedule_id" => "String",
            "filter_start" => "Time",
            "filter_end" => "Time",
            "include" => "String",
            "page_size" => "Integer",
            "page_number" => "Integer",
    },
    "v2.CreateScheduleOverrides" => {
            "schedule_id" => "String",
            "include" => "String",
            "body" => "CreateOverridesRequest",
    },
    "v2.DeleteScheduleOverride" => {
            "schedule_id" => "String",
            "override_id" => "String",
    },
    "v2.GetScheduleOnCallResponders" => {
            "include" => "String",
            "schedule_id" => "String",
            "filter_position" => "String",
            "filter_at_ts" => "String",
    },
    "v2.GetOnCallTeam" => {
            "team_id" => "String",
    },
    "v2.GetTeamOnCallUsers" => {
            "include" => "String",
            "team_id" => "String",
    },
    "v2.GetOnCallTeamRoutingRules" => {
            "team_id" => "String",
            "include" => "String",
    },
    "v2.SetOnCallTeamRoutingRules" => {
            "team_id" => "String",
            "include" => "String",
            "body" => "TeamRoutingRulesRequest",
    },
    "v2.ListUserNotificationChannels" => {
            "user_id" => "String",
    },
    "v2.CreateUserNotificationChannel" => {
            "user_id" => "String",
            "body" => "CreateUserNotificationChannelRequest",
    },
    "v2.DeleteUserNotificationChannel" => {
            "user_id" => "String",
            "channel_id" => "String",
    },
    "v2.GetUserNotificationChannel" => {
            "user_id" => "String",
            "channel_id" => "String",
    },
    "v2.ListUserNotificationRules" => {
            "include" => "String",
            "user_id" => "String",
    },
    "v2.CreateUserNotificationRule" => {
            "user_id" => "String",
            "body" => "CreateOnCallNotificationRuleRequest",
    },
    "v2.DeleteUserNotificationRule" => {
            "user_id" => "String",
            "rule_id" => "String",
    },
    "v2.GetUserNotificationRule" => {
            "user_id" => "String",
            "rule_id" => "String",
            "include" => "String",
    },
    "v2.UpdateUserNotificationRule" => {
            "user_id" => "String",
            "rule_id" => "String",
            "include" => "String",
            "body" => "UpdateOnCallNotificationRuleRequest",
    },
    "v2.CreateOnCallPage" => {
            "body" => "CreatePageRequest",
    },
    "v2.AcknowledgeOnCallPage" => {
            "page_id" => "UUID",
    },
    "v2.EscalateOnCallPage" => {
            "page_id" => "UUID",
    },
    "v2.RerouteOnCallPage" => {
            "page_id" => "UUID",
            "body" => "RerouteOnCallPageRequest",
    },
    "v2.ResolveOnCallPage" => {
            "page_id" => "UUID",
    },
    "v2.DisableCustomerOrg" => {
            "body" => "CustomerOrgDisableRequest",
    },
    "v2.ListOrgAuthorizedClients" => {
            "page_size" => "Integer",
            "page_number" => "Integer",
            "sort" => "String",
            "filter" => "String",
            "filter_oauth2_client_name" => "String",
            "filter_disabled" => "String",
            "include" => "String",
    },
    "v2.DeleteOrgAuthorizedClient" => {
            "org_authorized_client_id" => "String",
    },
    "v2.GetOrgAuthorizedClient" => {
            "org_authorized_client_id" => "String",
            "include" => "String",
            "filter_user_authorized_clients_disabled" => "String",
            "filter_user_authorized_clients_user_disabled" => "String",
    },
    "v2.UpdateOrgAuthorizedClient" => {
            "org_authorized_client_id" => "String",
            "body" => "OrgAuthorizedClientUpdateRequest",
    },
    "v2.DeleteOrgAuthorizedClientAllUserAuthorizations" => {
            "org_authorized_client_id" => "String",
            "user_id" => "String",
    },
    "v2.ListOrgAuthorizedClientUserAuthorizations" => {
            "org_authorized_client_id" => "String",
            "page_size" => "Integer",
            "page_number" => "Integer",
            "sort" => "OrgAuthorizedClientUserAuthorizationsSort",
            "filter_disabled" => "String",
            "filter_user_name" => "String",
            "filter_user_email" => "String",
            "filter_user_disabled" => "String",
    },
    "v2.DeleteOrgAuthorizedClientUserAuthorization" => {
            "org_authorized_client_id" => "String",
            "user_authorized_client_id" => "String",
    },
    "v2.ListOrgConnections" => {
            "sink_org_id" => "String",
            "source_org_id" => "String",
            "limit" => "Integer",
            "offset" => "Integer",
    },
    "v2.CreateOrgConnections" => {
            "body" => "OrgConnectionCreateRequest",
    },
    "v2.DeleteOrgConnections" => {
            "connection_id" => "UUID",
    },
    "v2.UpdateOrgConnections" => {
            "connection_id" => "UUID",
            "body" => "OrgConnectionUpdateRequest",
    },
    "v2.ListOrgGroupMemberships" => {
            "filter_org_group_id" => "UUID",
            "filter_org_uuid" => "UUID",
            "page_number" => "Integer",
            "page_size" => "Integer",
            "sort" => "OrgGroupMembershipSortOption",
    },
    "v2.CreateOrgGroupMemberships" => {
            "body" => "OrgGroupMembershipCreateRequest",
    },
    "v2.BulkUpdateOrgGroupMemberships" => {
            "body" => "OrgGroupMembershipBulkUpdateRequest",
    },
    "v2.DeleteOrgGroupMemberships" => {
            "filter_org_group_id" => "UUID",
            "body" => "OrgGroupMembershipBulkDeleteRequest",
    },
    "v2.DeleteOrgGroupMembership" => {
            "org_group_membership_id" => "UUID",
            "filter_org_group_id" => "UUID",
    },
    "v2.GetOrgGroupMembership" => {
            "org_group_membership_id" => "UUID",
    },
    "v2.UpdateOrgGroupMembership" => {
            "org_group_membership_id" => "UUID",
            "body" => "OrgGroupMembershipUpdateRequest",
    },
    "v2.ListOrgGroupPolicies" => {
            "filter_org_group_id" => "UUID",
            "filter_policy_name" => "String",
            "filter_policy_type" => "OrgGroupPolicyFilterPolicyTypeValue",
            "page_number" => "Integer",
            "page_size" => "Integer",
            "sort" => "OrgGroupPolicySortOption",
    },
    "v2.CreateOrgGroupPolicy" => {
            "body" => "OrgGroupPolicyCreateRequest",
    },
    "v2.DeleteOrgGroupPolicy" => {
            "org_group_policy_id" => "UUID",
    },
    "v2.GetOrgGroupPolicy" => {
            "org_group_policy_id" => "UUID",
    },
    "v2.UpdateOrgGroupPolicy" => {
            "org_group_policy_id" => "UUID",
            "body" => "OrgGroupPolicyUpdateRequest",
    },
    "v2.ListOrgGroupPolicyOverrides" => {
            "filter_org_group_id" => "UUID",
            "filter_policy_id" => "UUID",
            "page_number" => "Integer",
            "page_size" => "Integer",
            "sort" => "OrgGroupPolicyOverrideSortOption",
    },
    "v2.CreateOrgGroupPolicyOverride" => {
            "body" => "OrgGroupPolicyOverrideCreateRequest",
    },
    "v2.DeleteOrgGroupPolicyOverride" => {
            "org_group_policy_override_id" => "UUID",
    },
    "v2.GetOrgGroupPolicyOverride" => {
            "org_group_policy_override_id" => "UUID",
    },
    "v2.UpdateOrgGroupPolicyOverride" => {
            "org_group_policy_override_id" => "UUID",
            "body" => "OrgGroupPolicyOverrideUpdateRequest",
    },
    "v2.ListOrgGroupPolicySuggestions" => {
            "filter_org_group_id" => "UUID",
    },
    "v2.ListOrgGroups" => {
            "page_number" => "Integer",
            "page_size" => "Integer",
            "sort" => "OrgGroupSortOption",
    },
    "v2.CreateOrgGroup" => {
            "body" => "OrgGroupCreateRequest",
    },
    "v2.DeleteOrgGroup" => {
            "org_group_id" => "UUID",
    },
    "v2.GetOrgGroup" => {
            "org_group_id" => "UUID",
    },
    "v2.UpdateOrgGroup" => {
            "org_group_id" => "UUID",
            "body" => "OrgGroupUpdateRequest",
    },
    "v2.ListPermissions" => {
            "include_scopes" => "Boolean",
    },
    "v2.ListRoles" => {
            "page_size" => "Integer",
            "page_number" => "Integer",
            "sort" => "RolesSort",
            "filter" => "String",
            "filter_id" => "String",
    },
    "v2.CreateRole" => {
            "body" => "RoleCreateRequest",
    },
    "v2.DeleteRole" => {
            "role_id" => "String",
    },
    "v2.GetRole" => {
            "role_id" => "String",
    },
    "v2.UpdateRole" => {
            "role_id" => "String",
            "body" => "RoleUpdateRequest",
    },
    "v2.CloneRole" => {
            "role_id" => "String",
            "body" => "RoleCloneRequest",
    },
    "v2.RemovePermissionFromRole" => {
            "role_id" => "String",
            "body" => "RelationshipToPermission",
    },
    "v2.ListRolePermissions" => {
            "role_id" => "String",
    },
    "v2.AddPermissionToRole" => {
            "role_id" => "String",
            "body" => "RelationshipToPermission",
    },
    "v2.RemoveUserFromRole" => {
            "role_id" => "String",
            "body" => "RelationshipToUser",
    },
    "v2.ListRoleUsers" => {
            "role_id" => "String",
            "page_size" => "Integer",
            "page_number" => "Integer",
            "sort" => "String",
            "filter" => "String",
    },
    "v2.AddUserToRole" => {
            "role_id" => "String",
            "body" => "RelationshipToUser",
    },
    "v2.ListPowerpacks" => {
            "page_limit" => "Integer",
            "page_offset" => "Integer",
    },
    "v2.CreatePowerpack" => {
            "body" => "Powerpack",
    },
    "v2.DeletePowerpack" => {
            "powerpack_id" => "String",
    },
    "v2.GetPowerpack" => {
            "powerpack_id" => "String",
    },
    "v2.UpdatePowerpack" => {
            "powerpack_id" => "String",
            "body" => "Powerpack",
    },
    "v2.ListProcesses" => {
            "search" => "String",
            "tags" => "String",
            "from" => "Integer",
            "to" => "Integer",
            "page_limit" => "Integer",
            "page_cursor" => "String",
    },
    "v2.SubmitProductAnalyticsEvent" => {
            "body" => "ProductAnalyticsServerSideEventItem",
    },
    "v2.QueryProductAnalyticsList" => {
            "body" => "ProductAnalyticsAnalyticsListRequest",
    },
    "v2.QueryProductAnalyticsScalar" => {
            "body" => "ProductAnalyticsAnalyticsRequest",
    },
    "v2.QueryProductAnalyticsTimeseries" => {
            "body" => "ProductAnalyticsAnalyticsRequest",
    },
    "v2.QueryProductAnalyticsJourneyFunnel" => {
            "body" => "ProductAnalyticsJourneyFunnelRequest",
    },
    "v2.QueryProductAnalyticsJourneyList" => {
            "body" => "ProductAnalyticsJourneyListRequest",
    },
    "v2.QueryProductAnalyticsJourneyScalar" => {
            "body" => "ProductAnalyticsJourneyScalarRequest",
    },
    "v2.QueryProductAnalyticsJourneyTimeseries" => {
            "body" => "ProductAnalyticsFormulaJourneyRequest",
    },
    "v2.QueryProductAnalyticsRetentionGrid" => {
            "body" => "ProductAnalyticsRetentionGridRequest",
    },
    "v2.QueryProductAnalyticsRetentionList" => {
            "body" => "ProductAnalyticsRetentionListRequest",
    },
    "v2.QueryProductAnalyticsRetentionScalar" => {
            "body" => "ProductAnalyticsFormulaRetentionRequest",
    },
    "v2.QueryProductAnalyticsRetentionTimeseries" => {
            "body" => "ProductAnalyticsFormulaRetentionRequest",
    },
    "v2.QueryProductAnalyticsSankey" => {
            "body" => "ProductAnalyticsSankeyRequest",
    },
    "v2.GetAccountFacetInfo" => {
            "body" => "FacetInfoRequest",
    },
    "v2.QueryAccounts" => {
            "body" => "QueryAccountRequest",
    },
    "v2.QueryEventFilteredUsers" => {
            "body" => "QueryEventFilteredUsersRequest",
    },
    "v2.GetUserFacetInfo" => {
            "body" => "FacetInfoRequest",
    },
    "v2.QueryUsers" => {
            "body" => "QueryUsersRequest",
    },
    "v2.DeleteUserProfile" => {
            "user_id" => "String",
    },
    "v2.GetMapping" => {
            "entity" => "String",
    },
    "v2.CreateConnection" => {
            "entity" => "String",
            "body" => "CreateConnectionRequest",
    },
    "v2.UpdateConnection" => {
            "entity" => "String",
            "body" => "UpdateConnectionRequest",
    },
    "v2.DeleteConnection" => {
            "id" => "String",
            "entity" => "String",
    },
    "v2.ListConnections" => {
            "entity" => "String",
    },
    "v2.ListProductCatalogSKUs" => {
            "version" => "ProductCatalogSKUsAPIVersion",
            "as_of_date" => "Time",
    },
    "v2.GetPrunedTraceByID" => {
            "trace_id" => "String",
            "expand_span_id" => "Integer",
            "time_hint" => "Integer",
            "force_source" => "String",
            "include_path" => "Array<String>",
            "tag_include" => "Array<String>",
            "tag_exclude" => "Array<String>",
            "only_service_entry_spans" => "Boolean",
    },
    "v2.GetTraceByID" => {
            "trace_id" => "String",
            "include_fields" => "Array<String>",
    },
    "v2.BatchRowsQuery" => {
            "body" => "BatchRowsQueryRequest",
    },
    "v2.ListTables" => {
            "page_limit" => "Integer",
            "page_offset" => "Integer",
            "sort" => "ReferenceTableSortType",
            "filter_status" => "String",
            "filter_table_name_exact" => "String",
            "filter_table_name_contains" => "String",
    },
    "v2.CreateReferenceTable" => {
            "body" => "CreateTableRequest",
    },
    "v2.DeleteTable" => {
            "id" => "String",
    },
    "v2.GetTable" => {
            "id" => "String",
    },
    "v2.UpdateReferenceTable" => {
            "id" => "String",
            "body" => "PatchTableRequest",
    },
    "v2.DeleteRows" => {
            "id" => "String",
            "body" => "BatchDeleteRowsRequestArray",
    },
    "v2.GetRowsByID" => {
            "id" => "String",
            "row_id" => "Array<String>",
    },
    "v2.UpsertRows" => {
            "id" => "String",
            "body" => "BatchUpsertRowsRequestArray",
    },
    "v2.ListReferenceTableRows" => {
            "id" => "String",
            "page_limit" => "Integer",
            "page_continuation_token" => "String",
    },
    "v2.CreateReferenceTableUpload" => {
            "body" => "CreateUploadRequest",
    },
    "v2.CreateApplicationSecurityWafCustomRule" => {
            "body" => "ApplicationSecurityWafCustomRuleCreateRequest",
    },
    "v2.DeleteApplicationSecurityWafCustomRule" => {
            "custom_rule_id" => "String",
    },
    "v2.GetApplicationSecurityWafCustomRule" => {
            "custom_rule_id" => "String",
    },
    "v2.UpdateApplicationSecurityWafCustomRule" => {
            "custom_rule_id" => "String",
            "body" => "ApplicationSecurityWafCustomRuleUpdateRequest",
    },
    "v2.CreateApplicationSecurityWafExclusionFilter" => {
            "body" => "ApplicationSecurityWafExclusionFilterCreateRequest",
    },
    "v2.DeleteApplicationSecurityWafExclusionFilter" => {
            "exclusion_filter_id" => "String",
    },
    "v2.GetApplicationSecurityWafExclusionFilter" => {
            "exclusion_filter_id" => "String",
    },
    "v2.UpdateApplicationSecurityWafExclusionFilter" => {
            "exclusion_filter_id" => "String",
            "body" => "ApplicationSecurityWafExclusionFilterUpdateRequest",
    },
    "v2.ListApplicationSecurityWAFPolicies" => {
            "filter_env" => "String",
            "filter_service" => "String",
    },
    "v2.CreateApplicationSecurityWafPolicy" => {
            "body" => "ApplicationSecurityPolicyCreateRequest",
    },
    "v2.DeleteApplicationSecurityWafPolicy" => {
            "policy_id" => "String",
    },
    "v2.GetApplicationSecurityWafPolicy" => {
            "policy_id" => "String",
    },
    "v2.UpdateApplicationSecurityWafPolicy" => {
            "policy_id" => "String",
            "body" => "ApplicationSecurityPolicyUpdateRequest",
    },
    "v2.CreateApplicationSecurityDataScanner" => {
            "body" => "ApplicationSecurityDataScannerCreateRequest",
    },
    "v2.DeleteApplicationSecurityDataScanner" => {
            "scanner_id" => "String",
    },
    "v2.GetApplicationSecurityDataScanner" => {
            "scanner_id" => "String",
    },
    "v2.UpdateApplicationSecurityDataScanner" => {
            "scanner_id" => "String",
            "body" => "ApplicationSecurityDataScannerUpdateRequest",
    },
    "v2.GetAsmServiceByName" => {
            "service_filter" => "String",
    },
    "v2.ListCSMThreatsAgentRules" => {
            "policy_id" => "String",
    },
    "v2.CreateCSMThreatsAgentRule" => {
            "body" => "CloudWorkloadSecurityAgentRuleCreateRequest",
    },
    "v2.DeleteCSMThreatsAgentRule" => {
            "agent_rule_id" => "String",
            "policy_id" => "String",
    },
    "v2.GetCSMThreatsAgentRule" => {
            "agent_rule_id" => "String",
            "policy_id" => "String",
    },
    "v2.UpdateCSMThreatsAgentRule" => {
            "agent_rule_id" => "String",
            "policy_id" => "String",
            "body" => "CloudWorkloadSecurityAgentRuleUpdateRequest",
    },
    "v2.CreateCSMThreatsAgentPolicy" => {
            "body" => "CloudWorkloadSecurityAgentPolicyCreateRequest",
    },
    "v2.DeleteCSMThreatsAgentPolicy" => {
            "policy_id" => "String",
    },
    "v2.GetCSMThreatsAgentPolicy" => {
            "policy_id" => "String",
    },
    "v2.UpdateCSMThreatsAgentPolicy" => {
            "policy_id" => "String",
            "body" => "CloudWorkloadSecurityAgentPolicyUpdateRequest",
    },
    "v2.SearchCSMThreatsAgentEvents" => {
            "body" => "CSMThreatsAgentEventsSearchRequest",
    },
    "v2.GetRUMSdkConfig" => {
            "config_id" => "String",
    },
    "v2.UpdateRUMSdkConfig" => {
            "config_id" => "String",
            "body" => "RUMSdkConfigUpdateRequest",
    },
    "v2.ListReplayHeatmapSnapshots" => {
            "filter_device_type" => "String",
            "filter_view_name" => "String",
            "page_limit" => "Integer",
            "filter_application_id" => "UUID",
    },
    "v2.CreateReplayHeatmapSnapshot" => {
            "body" => "SnapshotCreateRequest",
    },
    "v2.DeleteReplayHeatmapSnapshot" => {
            "snapshot_id" => "String",
    },
    "v2.UpdateReplayHeatmapSnapshot" => {
            "snapshot_id" => "String",
            "body" => "SnapshotUpdateRequest",
    },
    "v2.ListDatasetReportSchedules" => {
            "dataset_id" => "String",
    },
    "v2.PrintReport" => {
            "body" => "PrintReportRequest",
    },
    "v2.CreateReportSchedule" => {
            "body" => "ReportScheduleCreateRequest",
    },
    "v2.ListReportSchedules" => {
            "page_limit" => "Integer",
            "page_offset" => "Integer",
            "filter_title" => "String",
            "filter_author_uuid" => "UUID",
            "filter_recipients" => "String",
    },
    "v2.GetReportSchedulesForResource" => {
            "resource_type" => "ReportScheduleResourceType",
            "resource_id" => "String",
    },
    "v2.DeleteReportSchedule" => {
            "schedule_uuid" => "UUID",
    },
    "v2.GetReportSchedule" => {
            "schedule_uuid" => "UUID",
    },
    "v2.PatchReportSchedule" => {
            "schedule_uuid" => "UUID",
            "body" => "ReportSchedulePatchRequest",
    },
    "v2.ToggleReportSchedule" => {
            "schedule_uuid" => "UUID",
            "body" => "ReportScheduleToggleRequest",
    },
    "v2.DeleteRestrictionPolicy" => {
            "resource_id" => "String",
    },
    "v2.GetRestrictionPolicy" => {
            "resource_id" => "String",
    },
    "v2.UpdateRestrictionPolicy" => {
            "resource_id" => "String",
            "allow_self_lockout" => "Boolean",
            "body" => "RestrictionPolicyUpdateRequest",
    },
    "v2.AggregateRUMEvents" => {
            "body" => "RUMAggregateRequest",
    },
    "v2.GetRUMApplications" => {
            "filter_rum_enabled" => "Boolean",
            "filter_product_analytics_enabled" => "Boolean",
            "filter_error_focused_mode_enabled" => "Boolean",
            "filter_remote_config_enabled" => "Boolean",
            "filter_rum_event_processing_state" => "RUMEventProcessingState",
            "filter_product_analytics_retention_state" => "RUMProductAnalyticsRetentionState",
    },
    "v2.CreateRUMApplication" => {
            "body" => "RUMApplicationCreateRequest",
    },
    "v2.GetRUMGeoIPProcessing" => {
            "app_id" => "UUID",
    },
    "v2.UpdateRUMGeoIPProcessing" => {
            "app_id" => "UUID",
            "body" => "RUMGeoIPProcessingUpdateRequest",
    },
    "v2.DeleteRUMApplication" => {
            "id" => "UUID",
    },
    "v2.GetRUMApplication" => {
            "id" => "UUID",
    },
    "v2.UpdateRUMApplication" => {
            "id" => "UUID",
            "body" => "RUMApplicationUpdateRequest",
    },
    "v2.ListRUMEvents" => {
            "filter_query" => "String",
            "filter_from" => "String",
            "filter_to" => "String",
            "sort" => "RUMSort",
            "page_cursor" => "String",
            "page_limit" => "Integer",
    },
    "v2.SearchRUMEvents" => {
            "body" => "RUMSearchEventsRequest",
    },
    "v2.QueryRUMTimeseries" => {
            "session_id" => "UUID",
            "application_id" => "UUID",
            "timeseries_name" => "RUMTimeseriesName",
            "from" => "Integer",
            "to" => "Integer",
    },
    "v2.AggregateRUMTimeseries" => {
            "session_id" => "UUID",
            "application_id" => "UUID",
            "timeseries_name" => "RUMTimeseriesName",
            "from" => "Integer",
            "to" => "Integer",
            "aggregations" => "Array<RUMTimeseriesAggregation>",
    },
    "v2.DeleteSourcemaps" => {
            "mapkind" => "SourcemapMapKind",
            "symbol_type" => "SourcemapSymbolType",
            "dry_run" => "Boolean",
            "filter_service" => "Array<String>",
            "filter_version" => "Array<String>",
            "filter_variant" => "Array<String>",
            "filter_id" => "Array<String>",
            "filter_build_id" => "Array<String>",
            "filter_uuid" => "Array<String>",
            "filter_platform" => "Array<String>",
            "filter_build_number" => "Array<String>",
            "filter_bundle_name" => "Array<String>",
            "filter_arch" => "Array<String>",
            "filter_symbol_source" => "Array<String>",
            "filter_origin" => "Array<String>",
            "filter_origin_version" => "Array<String>",
            "filter_filename" => "String",
            "filter_debug_id" => "String",
            "filter_gnu_build_id" => "String",
            "filter_go_build_id" => "String",
            "filter_file_hash" => "String",
    },
    "v2.GetSourcemaps" => {
            "debug_id" => "UUID",
            "filename" => "String",
            "service" => "String",
            "version" => "String",
    },
    "v2.ListSourcemaps" => {
            "search_by" => "SourcemapSearchBy",
            "mapkind" => "SourcemapMapKind",
            "symbol_type" => "SourcemapSymbolType",
            "page_after" => "String",
            "page_size" => "Integer",
            "page_number" => "Integer",
            "filter_service" => "Array<String>",
            "filter_version" => "Array<String>",
            "filter_variant" => "Array<String>",
            "filter_id" => "Array<String>",
            "filter_build_id" => "Array<String>",
            "filter_uuid" => "Array<String>",
            "filter_platform" => "Array<String>",
            "filter_build_number" => "Array<String>",
            "filter_bundle_name" => "Array<String>",
            "filter_arch" => "Array<String>",
            "filter_symbol_source" => "Array<String>",
            "filter_origin" => "Array<String>",
            "filter_origin_version" => "Array<String>",
            "filter_filename" => "String",
            "filter_debug_id" => "UUID",
            "filter_gnu_build_id" => "String",
            "filter_go_build_id" => "String",
            "filter_file_hash" => "String",
    },
    "v2.RestoreSourcemaps" => {
            "mapkind" => "SourcemapMapKind",
            "symbol_type" => "SourcemapSymbolType",
            "dry_run" => "Boolean",
            "filter_service" => "Array<String>",
            "filter_version" => "Array<String>",
            "filter_variant" => "Array<String>",
            "filter_id" => "Array<String>",
            "filter_build_id" => "Array<String>",
            "filter_uuid" => "Array<String>",
            "filter_platform" => "Array<String>",
            "filter_build_number" => "Array<String>",
            "filter_bundle_name" => "Array<String>",
            "filter_arch" => "Array<String>",
            "filter_symbol_source" => "Array<String>",
            "filter_origin" => "Array<String>",
            "filter_origin_version" => "Array<String>",
            "filter_filename" => "String",
            "filter_debug_id" => "String",
            "filter_gnu_build_id" => "String",
            "filter_go_build_id" => "String",
            "filter_file_hash" => "String",
    },
    "v2.GetServiceRepositoryInfo" => {
            "body" => "ServiceRepositoryInfoRequest",
    },
    "v2.OrderRetentionFilters" => {
            "app_id" => "UUID",
            "body" => "RUMRetentionFiltersOrderRequest",
    },
    "v2.ListRUMRetentionFilterSuggestions" => {
            "app_id" => "UUID",
    },
    "v2.ListRetentionFilters" => {
            "app_id" => "UUID",
    },
    "v2.CreateRetentionFilter" => {
            "app_id" => "UUID",
            "body" => "RUMRetentionFilterCreateRequest",
    },
    "v2.ListExclusionFilters" => {
            "app_id" => "UUID",
    },
    "v2.CreateExclusionFilter" => {
            "app_id" => "UUID",
            "body" => "RUMExclusionFilterCreateRequest",
    },
    "v2.DeleteExclusionFilter" => {
            "app_id" => "UUID",
            "ef_id" => "String",
    },
    "v2.GetExclusionFilter" => {
            "app_id" => "UUID",
            "ef_id" => "String",
    },
    "v2.UpdateExclusionFilter" => {
            "app_id" => "UUID",
            "ef_id" => "String",
            "body" => "RUMExclusionFilterUpdateRequest",
    },
    "v2.ListPermanentRetentionFilters" => {
            "app_id" => "UUID",
    },
    "v2.GetPermanentRetentionFilter" => {
            "app_id" => "UUID",
            "permanent_rf_id" => "RUMPermanentRetentionFilterID",
    },
    "v2.UpdatePermanentRetentionFilter" => {
            "app_id" => "UUID",
            "permanent_rf_id" => "RUMPermanentRetentionFilterID",
            "body" => "RUMPermanentRetentionFilterUpdateRequest",
    },
    "v2.DeleteRetentionFilter" => {
            "app_id" => "UUID",
            "rf_id" => "String",
    },
    "v2.GetRetentionFilter" => {
            "app_id" => "UUID",
            "rf_id" => "String",
    },
    "v2.UpdateRetentionFilter" => {
            "app_id" => "UUID",
            "rf_id" => "String",
            "body" => "RUMRetentionFilterUpdateRequest",
    },
    "v2.UpdateRUMConfig" => {
            "body" => "RUMConfigUpdateRequest",
    },
    "v2.CreateRUMConfig" => {
            "body" => "RUMConfigCreateRequest",
    },
    "v2.ListRUMArchiveConfigs" => {
            "page_number" => "Integer",
            "page_size" => "Integer",
    },
    "v2.DeleteRUMArchiveConfig" => {
            "app_id" => "UUID",
    },
    "v2.GetRUMArchiveConfig" => {
            "app_id" => "UUID",
    },
    "v2.UpdateRUMArchiveConfig" => {
            "app_id" => "UUID",
            "body" => "RUMArchiveConfigUpsertRequest",
    },
    "v2.CreateRUMMetric" => {
            "body" => "RUMMetricCreateRequest",
    },
    "v2.DeleteRUMMetric" => {
            "metric_id" => "String",
    },
    "v2.GetRUMMetric" => {
            "metric_id" => "String",
    },
    "v2.UpdateRUMMetric" => {
            "metric_id" => "String",
            "body" => "RUMMetricUpdateRequest",
    },
    "v2.DeleteRUMQuotaConfig" => {
            "scope_type" => "RUMRetentionQuotaScopeType",
            "scope_id" => "UUID",
    },
    "v2.GetRUMQuotaConfig" => {
            "scope_type" => "RUMRetentionQuotaScopeType",
            "scope_id" => "UUID",
    },
    "v2.UpsertRUMQuotaConfig" => {
            "scope_type" => "RUMRetentionQuotaScopeType",
            "scope_id" => "UUID",
            "body" => "RUMRetentionQuotaConfigUpdateRequest",
    },
    "v2.ListTeamsOwnershipMappings" => {
            "filter_view_name" => "Array<String>",
            "filter_team_handle" => "Array<String>",
            "filter_application_id" => "Array<UUID>",
            "filter_service" => "Array<String>",
    },
    "v2.CreateTeamsOwnershipMapping" => {
            "body" => "TeamsOwnershipMappingCreateRequest",
    },
    "v2.CreateTeamsOwnershipMappingsBatch" => {
            "body" => "TeamsOwnershipMappingBatchRequest",
    },
    "v2.DeleteTeamsOwnershipMapping" => {
            "id" => "String",
    },
    "v2.GetTeamsOwnershipMapping" => {
            "id" => "String",
    },
    "v2.ListTeamsOwnershipRules" => {
            "filter_view_name" => "Array<String>",
            "filter_team_handle" => "Array<String>",
            "filter_application_id" => "Array<UUID>",
            "filter_service" => "Array<String>",
    },
    "v2.CreateRUMOperation" => {
            "body" => "RUMOperationCreateRequest",
    },
    "v2.GetRUMOperationByName" => {
            "name" => "String",
    },
    "v2.ListRUMOperations" => {
            "query" => "String",
            "page_offset" => "Integer",
            "page_limit" => "Integer",
            "creator" => "String",
            "team" => "String",
            "feature_id" => "String",
            "application_id" => "UUID",
    },
    "v2.ListRUMOperationStrongLinks" => {
            "operation_id" => "String",
            "feature_id" => "String",
            "page_offset" => "Integer",
            "page_limit" => "Integer",
    },
    "v2.CreateRUMOperationStrongLink" => {
            "body" => "RUMOperationStrongLinkCreateRequest",
    },
    "v2.DeleteRUMOperationStrongLink" => {
            "rum_operation_id" => "String",
            "feature_id" => "String",
    },
    "v2.UpdateRUMOperationStrongLink" => {
            "rum_operation_id" => "String",
            "feature_id" => "String",
            "body" => "RUMOperationStrongLinkUpdateRequest",
    },
    "v2.DeleteRUMOperation" => {
            "rum_operation_id" => "String",
    },
    "v2.GetRUMOperation" => {
            "rum_operation_id" => "String",
    },
    "v2.UpdateRUMOperation" => {
            "rum_operation_id" => "String",
            "body" => "RUMOperationUpdateRequest",
    },
    "v2.QueryAggregatedLongTasks" => {
            "body" => "AggregatedLongTasksRequest",
    },
    "v2.QueryAggregatedWaterfall" => {
            "body" => "AggregatedWaterfallRequest",
    },
    "v2.GetRUMRecoverySessionCount" => {
            "body" => "RUMRecoveryCountRequest",
    },
    "v2.ListRUMRecoveryBatchRequests" => {
            "type" => "RUMRecoveryBatchRequestType",
            "limit" => "Integer",
            "cursor" => "String",
            "from" => "Integer",
            "to" => "Integer",
            "query" => "String",
    },
    "v2.CreateRUMRecoveryRequest" => {
            "body" => "RUMRecoveryCreateRequest",
    },
    "v2.GetRUMRecoveryRequest" => {
            "request_id" => "UUID",
    },
    "v2.UpdateRUMRecoveryBatchRequest" => {
            "request_id" => "UUID",
            "body" => "RUMRecoveryCancelRequest",
    },
    "v2.SearchRUMArchiveSessions" => {
            "body" => "RUMArchiveSessionsSearchRequest",
    },
    "v2.ListRUMReplayPlaylists" => {
            "filter_created_by_uuid" => "String",
            "filter_query" => "String",
            "page_number" => "Integer",
            "page_size" => "Integer",
    },
    "v2.CreateRUMReplayPlaylist" => {
            "body" => "Playlist",
    },
    "v2.DeleteRUMReplayPlaylist" => {
            "playlist_id" => "Integer",
    },
    "v2.GetRUMReplayPlaylist" => {
            "playlist_id" => "Integer",
    },
    "v2.UpdateRUMReplayPlaylist" => {
            "playlist_id" => "Integer",
            "body" => "Playlist",
    },
    "v2.BulkRemoveRUMReplayPlaylistSessions" => {
            "playlist_id" => "Integer",
            "body" => "SessionIdArray",
    },
    "v2.ListRUMReplayPlaylistSessions" => {
            "playlist_id" => "Integer",
            "page_number" => "Integer",
            "page_size" => "Integer",
    },
    "v2.RemoveRUMReplaySessionFromPlaylist" => {
            "playlist_id" => "Integer",
            "session_id" => "String",
    },
    "v2.AddRUMReplaySessionToPlaylist" => {
            "data_source" => "String",
            "ts" => "Integer",
            "playlist_id" => "Integer",
            "session_id" => "String",
    },
    "v2.GetSegments" => {
            "view_id" => "String",
            "source" => "String",
            "session_id" => "String",
            "ts" => "Integer",
            "max_list_size" => "Integer",
            "paging" => "String",
    },
    "v2.ListRUMReplaySessionWatchers" => {
            "page_size" => "Integer",
            "page_number" => "Integer",
            "session_id" => "String",
    },
    "v2.DeleteRUMReplaySessionWatch" => {
            "session_id" => "String",
    },
    "v2.CreateRUMReplaySessionWatch" => {
            "session_id" => "String",
            "body" => "Watch",
    },
    "v2.ListRUMReplayViewershipHistorySessions" => {
            "filter_watched_at_start" => "Integer",
            "page_number" => "Integer",
            "filter_created_by" => "String",
            "filter_watched_at_end" => "Integer",
            "filter_session_ids" => "String",
            "page_size" => "Integer",
            "filter_application_id" => "UUID",
    },
    "v2.ListScorecardCampaigns" => {
            "page_size" => "Integer",
            "page_limit" => "Integer",
            "page_offset" => "Integer",
            "filter_campaign_name" => "String",
            "filter_campaign_status" => "String",
            "filter_campaign_owner" => "String",
            "filter_campaign_id" => "String",
            "filter_rule_id" => "String",
            "filter_rule_level" => "String",
            "filter_rule_name" => "String",
            "filter_rule_owner" => "String",
            "filter_rule_scorecard_id" => "String",
            "filter_rule_enabled" => "Boolean",
            "filter_rule_custom" => "Boolean",
            "sort" => "String",
            "include" => "String",
            "include_meta" => "Boolean",
    },
    "v2.CreateScorecardCampaign" => {
            "body" => "CreateCampaignRequest",
    },
    "v2.DeleteScorecardCampaign" => {
            "campaign_id" => "String",
    },
    "v2.GetScorecardCampaign" => {
            "campaign_id" => "String",
            "include" => "String",
            "include_meta" => "Boolean",
    },
    "v2.UpdateScorecardCampaign" => {
            "campaign_id" => "String",
            "body" => "UpdateCampaignRequest",
    },
    "v2.ListScorecardOutcomes" => {
            "page_size" => "Integer",
            "page_offset" => "Integer",
            "include" => "String",
            "sort" => "String",
            "fields_outcome" => "String",
            "fields_rule" => "String",
            "filter_outcome_service_name" => "String",
            "filter_outcome_state" => "String",
            "filter_rule_enabled" => "Boolean",
            "filter_rule_is_enabled" => "Boolean",
            "filter_rule_is_custom" => "Boolean",
            "filter_rule_id" => "String",
            "filter_rule_name" => "String",
            "filter_rule_level" => "String",
            "filter_rule_owner" => "String",
            "filter_rule_scorecard_id" => "String",
            "filter_campaign_id" => "String",
            "filter_entity_reference" => "String",
            "filter_entity_query" => "String",
            "filter_entity_tags" => "String",
    },
    "v2.UpdateScorecardOutcomes" => {
            "body" => "UpdateOutcomesAsyncRequest",
    },
    "v2.CreateScorecardOutcomesBatch" => {
            "body" => "OutcomesBatchRequest",
    },
    "v2.ListScorecardRules" => {
            "page_size" => "Integer",
            "page_offset" => "Integer",
            "include" => "String",
            "filter_rule_id" => "String",
            "filter_rule_enabled" => "Boolean",
            "filter_rule_custom" => "Boolean",
            "filter_rule_name" => "String",
            "filter_rule_description" => "String",
            "fields_rule" => "String",
            "fields_scorecard" => "String",
    },
    "v2.CreateScorecardRule" => {
            "body" => "CreateRuleRequest",
    },
    "v2.DeleteScorecardRule" => {
            "rule_id" => "String",
    },
    "v2.UpdateScorecardRule" => {
            "rule_id" => "String",
            "body" => "UpdateRuleRequest",
    },
    "v2.UnlinkWorkflowFromScorecardRule" => {
            "rule_id" => "String",
    },
    "v2.LinkWorkflowToScorecardRule" => {
            "rule_id" => "String",
            "workflow_id" => "UUID",
    },
    "v2.ListScorecards" => {
            "page_offset" => "Integer",
            "page_size" => "Integer",
            "filter_scorecard_id" => "String",
            "filter_scorecard_name" => "String",
            "filter_scorecard_description" => "String",
    },
    "v2.ListScorecardScores" => {
            "aggregation" => "ScorecardScoresAggregation",
            "filter_rule_id" => "String",
            "filter_rule_name" => "String",
            "filter_rule_level" => "String",
            "filter_rule_scorecard_id" => "String",
            "filter_rule_is_custom" => "Boolean",
            "filter_rule_is_enabled" => "Boolean",
            "filter_rule_owner" => "String",
            "filter_campaign_id" => "String",
            "filter_entity_reference" => "String",
            "filter_entity_query" => "String",
            "filter_entity_tags" => "String",
            "fields_score" => "String",
            "sort" => "String",
            "page_offset" => "Integer",
            "page_size" => "Integer",
            "page_limit" => "Integer",
    },
    "v2.UnassignSeatsUser" => {
            "body" => "UnassignSeatsUserRequest",
    },
    "v2.GetSeatsUsers" => {
            "product_code" => "String",
            "page_limit" => "Integer",
            "page_cursor" => "String",
    },
    "v2.AssignSeatsUser" => {
            "body" => "AssignSeatsUserRequest",
    },
    "v2.ListEntityRiskScores" => {
            "from" => "Integer",
            "to" => "Integer",
            "page_size" => "Integer",
            "page_number" => "Integer",
            "page_query_id" => "String",
            "filter_sort" => "String",
            "filter_query" => "String",
            "entity_type" => "Array<String>",
    },
    "v2.GetEntityRiskScore" => {
            "entity_id" => "String",
    },
    "v2.GetEntityRiskContributors" => {
            "entity_id" => "String",
            "limit" => "Integer",
            "sort" => "EntityRiskContributorsSort",
            "filter_type" => "Array<EntityRiskContributorType>",
            "filter_severity" => "Array<SecurityEntityRiskScoreAttributesSeverity>",
            "filter_log_source" => "Array<String>",
            "filter_contributing_only" => "Boolean",
    },
    "v2.ListSecurityIaCCustomRules" => {
            "page_size" => "Integer",
            "page_number" => "Integer",
            "filter_platform" => "SecurityIaCCustomRulePlatform",
            "filter_provider" => "String",
            "filter_is_published" => "Boolean",
            "filter_query" => "String",
    },
    "v2.CreateSecurityIaCCustomRule" => {
            "body" => "SecurityIaCCustomRuleCreateRequest",
    },
    "v2.ValidateSecurityIaCCustomRule" => {
            "body" => "SecurityIaCCustomRuleValidationRequest",
    },
    "v2.DeleteSecurityIaCCustomRule" => {
            "rule_id" => "String",
    },
    "v2.GetSecurityIaCCustomRule" => {
            "rule_id" => "String",
    },
    "v2.UpdateSecurityIaCCustomRule" => {
            "rule_id" => "String",
            "body" => "SecurityIaCCustomRuleUpdateRequest",
    },
    "v2.PublishSecurityIaCCustomRule" => {
            "rule_id" => "String",
            "body" => "SecurityIaCCustomRulePublishRequest",
    },
    "v2.ListSecurityIaCCustomRuleRevisions" => {
            "rule_id" => "String",
            "page_size" => "Integer",
            "page_number" => "Integer",
    },
    "v2.AddSTIXThreatIntel" => {
            "ti_vendor" => "String",
            "content_encoding" => "STIXContentEncoding",
            "body" => "STIXBundleRequest",
    },
    "v2.UpdateSecurityAgentGlobalKnowledge" => {
            "body" => "SecurityAgentGlobalKnowledgeUpdateRequest",
    },
    "v2.ListSecurityAgentInvestigations" => {
            "filter_signal_id" => "String",
            "filter_title" => "String",
            "filter_from" => "String",
            "filter_to" => "String",
            "filter_verdict" => "String",
            "filter_state" => "String",
            "filter_rule_id" => "String",
            "filter_rule_type" => "String",
            "filter_signal_severity" => "String",
            "filter_signal_source" => "String",
            "filter_tags" => "String",
            "filter_entity" => "String",
            "sort" => "String",
            "page_number" => "Integer",
            "page_size" => "Integer",
    },
    "v2.CreateSecurityAgentInvestigation" => {
            "body" => "SecurityAgentInvestigationCreateRequest",
    },
    "v2.CountSecurityAgentInvestigations" => {
            "field" => "SecurityAgentInvestigationCountField",
            "filter_title" => "String",
            "filter_from" => "String",
            "filter_to" => "String",
            "filter_verdict" => "String",
            "filter_rule_id" => "String",
            "filter_rule_type" => "String",
            "filter_signal_severity" => "String",
            "filter_signal_source" => "String",
            "filter_tags" => "String",
            "filter_entity" => "String",
    },
    "v2.GetSecurityAgentInvestigation" => {
            "investigation_id" => "String",
            "fields_investigations" => "Array<SecurityAgentInvestigationField>",
    },
    "v2.UpdateSecurityAgentOutreachMode" => {
            "body" => "SecurityAgentOutreachModeUpdateRequest",
    },
    "v2.AddSecurityAgentOutreachPolicyDomain" => {
            "body" => "SecurityAgentOutreachDomainAddRequest",
    },
    "v2.RemoveSecurityAgentOutreachPolicyDomain" => {
            "domain" => "String",
    },
    "v2.UpdateSecurityAgentOutreachPolicyRules" => {
            "body" => "SecurityAgentOutreachRulesUpdateRequest",
    },
    "v2.ListSecurityAgentSituationalKnowledge" => {
            "filter_query" => "String",
            "filter_status" => "SecurityAgentSituationalKnowledgeStatus",
            "filter_id" => "Array<String>",
            "filter_author_uuid" => "Array<String>",
            "filter_expires_before" => "Time",
            "filter_expires_after" => "Time",
            "sort" => "SecurityAgentSituationalKnowledgeSort",
            "page_number" => "Integer",
            "page_size" => "Integer",
    },
    "v2.CreateSecurityAgentSituationalKnowledge" => {
            "body" => "SecurityAgentSituationalKnowledgeCreateRequest",
    },
    "v2.DeleteSecurityAgentSituationalKnowledge" => {
            "knowledge_id" => "String",
    },
    "v2.GetSecurityAgentSituationalKnowledge" => {
            "knowledge_id" => "String",
    },
    "v2.UpdateSecurityAgentSituationalKnowledge" => {
            "knowledge_id" => "String",
            "body" => "SecurityAgentSituationalKnowledgeUpdateRequest",
    },
    "v2.ListSecurityAgentSkills" => {
            "filter_status" => "SecurityAgentSkillStatus",
            "page_number" => "Integer",
            "page_size" => "Integer",
    },
    "v2.CreateSecurityAgentSkill" => {
            "body" => "SecurityAgentSkillCreateRequest",
    },
    "v2.DeleteSecurityAgentSkill" => {
            "knowledge_id" => "String",
    },
    "v2.GetSecurityAgentSkill" => {
            "knowledge_id" => "String",
    },
    "v2.UpdateSecurityAgentSkill" => {
            "knowledge_id" => "String",
            "body" => "SecurityAgentSkillUpdateRequest",
    },
    "v2.ReorderScanningGroups" => {
            "body" => "SensitiveDataScannerConfigRequest",
    },
    "v2.CreateScanningGroup" => {
            "body" => "SensitiveDataScannerGroupCreateRequest",
    },
    "v2.DeleteScanningGroup" => {
            "group_id" => "String",
            "body" => "SensitiveDataScannerGroupDeleteRequest",
    },
    "v2.UpdateScanningGroup" => {
            "group_id" => "String",
            "body" => "SensitiveDataScannerGroupUpdateRequest",
    },
    "v2.CreateScanningRule" => {
            "body" => "SensitiveDataScannerRuleCreateRequest",
    },
    "v2.DeleteScanningRule" => {
            "rule_id" => "String",
            "body" => "SensitiveDataScannerRuleDeleteRequest",
    },
    "v2.UpdateScanningRule" => {
            "rule_id" => "String",
            "body" => "SensitiveDataScannerRuleUpdateRequest",
    },
    "v2.ListTargetScanningGroups" => {
            "filter_target" => "SensitiveDataScannerGroupTargetType",
    },
    "v2.GetScanningGroup" => {
            "group_id" => "String",
    },
    "v2.CreateServiceAccount" => {
            "body" => "ServiceAccountCreateRequest",
    },
    "v2.ListServiceAccountAccessTokens" => {
            "service_account_id" => "String",
            "page_size" => "Integer",
            "page_number" => "Integer",
            "sort" => "PersonalAccessTokensSort",
            "filter" => "String",
            "filter_leaked" => "Boolean",
            "include" => "Array<PersonalAccessTokensIncludeQueryParameterItem>",
    },
    "v2.CreateServiceAccountAccessToken" => {
            "service_account_id" => "String",
            "body" => "ServiceAccountAccessTokenCreateRequest",
    },
    "v2.RevokeServiceAccountAccessToken" => {
            "service_account_id" => "String",
            "token_id" => "String",
    },
    "v2.GetServiceAccountAccessToken" => {
            "service_account_id" => "String",
            "token_id" => "String",
            "include" => "Array<PersonalAccessTokensIncludeQueryParameterItem>",
    },
    "v2.UpdateServiceAccountAccessToken" => {
            "service_account_id" => "String",
            "token_id" => "String",
            "body" => "ServiceAccountAccessTokenUpdateRequest",
    },
    "v2.ListServiceAccountApplicationKeys" => {
            "service_account_id" => "String",
            "page_size" => "Integer",
            "page_number" => "Integer",
            "sort" => "ApplicationKeysSort",
            "filter" => "String",
            "filter_created_at_start" => "String",
            "filter_created_at_end" => "String",
    },
    "v2.CreateServiceAccountApplicationKey" => {
            "service_account_id" => "String",
            "body" => "ApplicationKeyCreateRequest",
    },
    "v2.DeleteServiceAccountApplicationKey" => {
            "service_account_id" => "String",
            "app_key_id" => "String",
    },
    "v2.GetServiceAccountApplicationKey" => {
            "service_account_id" => "String",
            "app_key_id" => "String",
    },
    "v2.UpdateServiceAccountApplicationKey" => {
            "service_account_id" => "String",
            "app_key_id" => "String",
            "body" => "ApplicationKeyUpdateRequest",
    },
    "v2.ListServiceDefinitions" => {
            "page_size" => "Integer",
            "page_number" => "Integer",
            "schema_version" => "ServiceDefinitionSchemaVersions",
    },
    "v2.CreateOrUpdateServiceDefinitions" => {
            "body" => "ServiceDefinitionsCreateRequest",
    },
    "v2.DeleteServiceDefinition" => {
            "service_name" => "String",
    },
    "v2.GetServiceDefinition" => {
            "service_name" => "String",
            "schema_version" => "ServiceDefinitionSchemaVersions",
    },
    "v2.CreateSLOReportJob" => {
            "body" => "SloReportCreateRequest",
    },
    "v2.GetSLOReport" => {
            "report_id" => "String",
    },
    "v2.GetSLOReportJobStatus" => {
            "report_id" => "String",
    },
    "v2.GetSloStatus" => {
            "slo_id" => "String",
            "from_ts" => "Integer",
            "to_ts" => "Integer",
            "disable_corrections" => "Boolean",
    },
    "v2.CreateSnapshot" => {
            "body" => "CreateSnapshotRequest",
    },
    "v2.AggregateSpans" => {
            "body" => "SpansAggregateRequest",
    },
    "v2.ListSpansGet" => {
            "filter_query" => "String",
            "filter_from" => "String",
            "filter_to" => "String",
            "sort" => "SpansSort",
            "page_cursor" => "String",
            "page_limit" => "Integer",
    },
    "v2.ListSpans" => {
            "body" => "SpansListRequest",
    },
    "v2.CreateSCAResult" => {
            "body" => "ScaRequest",
    },
    "v2.CreateSCAScan" => {
            "body" => "McpScanRequest",
    },
    "v2.GetSCAScan" => {
            "job_id" => "String",
    },
    "v2.CreateSCAResolveVulnerableSymbols" => {
            "body" => "ResolveVulnerableSymbolsRequest",
    },
    "v2.CreateAiMemoryViolationResult" => {
            "body" => "AiMemoryViolationResultRequest",
    },
    "v2.DeleteAiMemoryViolationResult" => {
            "id" => "String",
    },
    "v2.ListAiCustomRulesets" => {
            "page_offset" => "Integer",
            "page_limit" => "Integer",
    },
    "v2.CreateAiCustomRuleset" => {
            "body" => "AiCustomRulesetRequest",
    },
    "v2.DeleteAiCustomRuleset" => {
            "ruleset_name" => "String",
    },
    "v2.GetAiCustomRuleset" => {
            "ruleset_name" => "String",
    },
    "v2.UpdateAiCustomRuleset" => {
            "ruleset_name" => "String",
            "body" => "AiCustomRulesetUpdateRequest",
    },
    "v2.CreateAiCustomRule" => {
            "ruleset_name" => "String",
            "body" => "AiCustomRuleRequest",
    },
    "v2.DeleteAiCustomRule" => {
            "ruleset_name" => "String",
            "rule_name" => "String",
    },
    "v2.GetAiCustomRule" => {
            "ruleset_name" => "String",
            "rule_name" => "String",
    },
    "v2.ListAiCustomRuleRevisions" => {
            "ruleset_name" => "String",
            "rule_name" => "String",
            "page_offset" => "Integer",
            "page_limit" => "Integer",
    },
    "v2.CreateAiCustomRuleRevision" => {
            "ruleset_name" => "String",
            "rule_name" => "String",
            "body" => "AiCustomRuleRevisionRequest",
    },
    "v2.GetAiCustomRuleRevision" => {
            "ruleset_name" => "String",
            "rule_name" => "String",
            "id" => "String",
    },
    "v2.CreateCustomRuleset" => {
            "body" => "CustomRulesetRequest",
    },
    "v2.DeleteCustomRuleset" => {
            "ruleset_name" => "String",
    },
    "v2.GetCustomRuleset" => {
            "ruleset_name" => "String",
    },
    "v2.UpdateCustomRuleset" => {
            "ruleset_name" => "String",
            "body" => "CustomRulesetRequest",
    },
    "v2.CreateCustomRule" => {
            "ruleset_name" => "String",
            "body" => "CustomRuleRequest",
    },
    "v2.DeleteCustomRule" => {
            "ruleset_name" => "String",
            "rule_name" => "String",
    },
    "v2.GetCustomRule" => {
            "ruleset_name" => "String",
            "rule_name" => "String",
    },
    "v2.ListCustomRuleRevisions" => {
            "ruleset_name" => "String",
            "rule_name" => "String",
            "page_offset" => "Integer",
            "page_limit" => "Integer",
    },
    "v2.CreateCustomRuleRevision" => {
            "ruleset_name" => "String",
            "rule_name" => "String",
            "body" => "CustomRuleRevisionRequest",
    },
    "v2.RevertCustomRuleRevision" => {
            "ruleset_name" => "String",
            "rule_name" => "String",
            "body" => "RevertCustomRuleRevisionRequest",
    },
    "v2.GetCustomRuleRevision" => {
            "ruleset_name" => "String",
            "rule_name" => "String",
            "id" => "String",
    },
    "v2.ListStatusPages" => {
            "page_offset" => "Integer",
            "page_limit" => "Integer",
            "filter_domain_prefix" => "String",
            "filter_name" => "String",
            "include" => "String",
    },
    "v2.CreateStatusPage" => {
            "include" => "String",
            "body" => "CreateStatusPageRequest",
    },
    "v2.ListDegradations" => {
            "filter_page_id" => "String",
            "page_offset" => "Integer",
            "page_limit" => "Integer",
            "include" => "String",
            "filter_status" => "String",
            "sort" => "String",
            "filter_source_id" => "String",
    },
    "v2.ListMaintenances" => {
            "filter_page_id" => "String",
            "page_offset" => "Integer",
            "page_limit" => "Integer",
            "include" => "String",
            "filter_status" => "String",
            "sort" => "String",
    },
    "v2.DeleteStatusPage" => {
            "page_id" => "UUID",
    },
    "v2.GetStatusPage" => {
            "page_id" => "UUID",
            "include" => "String",
    },
    "v2.UpdateStatusPage" => {
            "delete_subscribers" => "Boolean",
            "page_id" => "UUID",
            "include" => "String",
            "body" => "PatchStatusPageRequest",
    },
    "v2.ListEmailAccessPolicies" => {
            "page_id" => "UUID",
            "include" => "String",
    },
    "v2.CreateEmailAccessPolicy" => {
            "page_id" => "UUID",
            "include" => "String",
            "body" => "CreateStatusPageEmailAccessPolicyRequest",
    },
    "v2.DeleteEmailAccessPolicy" => {
            "page_id" => "UUID",
            "policy_id" => "UUID",
    },
    "v2.ListComponents" => {
            "page_id" => "UUID",
            "include" => "String",
    },
    "v2.CreateComponent" => {
            "page_id" => "UUID",
            "include" => "String",
            "body" => "CreateComponentRequest",
    },
    "v2.DeleteComponent" => {
            "page_id" => "UUID",
            "component_id" => "UUID",
    },
    "v2.GetComponent" => {
            "page_id" => "UUID",
            "component_id" => "UUID",
            "include" => "String",
    },
    "v2.UpdateComponent" => {
            "page_id" => "UUID",
            "component_id" => "UUID",
            "include" => "String",
            "body" => "PatchComponentRequest",
    },
    "v2.ListDegradationTemplates" => {
            "include" => "String",
            "page_id" => "UUID",
    },
    "v2.CreateDegradationTemplate" => {
            "page_id" => "UUID",
            "include" => "String",
            "body" => "CreateDegradationTemplateRequest",
    },
    "v2.DeleteDegradationTemplate" => {
            "page_id" => "UUID",
            "template_id" => "UUID",
    },
    "v2.GetDegradationTemplate" => {
            "page_id" => "UUID",
            "template_id" => "UUID",
            "include" => "String",
    },
    "v2.UpdateDegradationTemplate" => {
            "template_id" => "UUID",
            "include" => "String",
            "page_id" => "UUID",
            "body" => "PatchDegradationTemplateRequest",
    },
    "v2.CreateDegradation" => {
            "page_id" => "UUID",
            "notify_subscribers" => "Boolean",
            "include" => "String",
            "body" => "CreateDegradationRequest",
    },
    "v2.CreateBackfilledDegradation" => {
            "include" => "String",
            "page_id" => "UUID",
            "body" => "CreateBackfilledDegradationRequest",
    },
    "v2.DeleteDegradation" => {
            "page_id" => "UUID",
            "degradation_id" => "UUID",
    },
    "v2.GetDegradation" => {
            "page_id" => "UUID",
            "degradation_id" => "UUID",
            "include" => "String",
    },
    "v2.UpdateDegradation" => {
            "page_id" => "UUID",
            "notify_subscribers" => "Boolean",
            "degradation_id" => "UUID",
            "include" => "String",
            "body" => "PatchDegradationRequest",
    },
    "v2.SoftDeleteDegradationUpdate" => {
            "degradation_id" => "UUID",
            "page_id" => "UUID",
            "update_id" => "UUID",
    },
    "v2.EditDegradationUpdate" => {
            "degradation_id" => "UUID",
            "include" => "String",
            "page_id" => "UUID",
            "update_id" => "UUID",
            "body" => "PatchDegradationUpdateRequest",
    },
    "v2.ListMaintenanceTemplates" => {
            "page_id" => "UUID",
            "include" => "String",
    },
    "v2.CreateMaintenanceTemplate" => {
            "page_id" => "UUID",
            "include" => "String",
            "body" => "CreateMaintenanceTemplateRequest",
    },
    "v2.DeleteMaintenanceTemplate" => {
            "page_id" => "UUID",
            "template_id" => "UUID",
    },
    "v2.GetMaintenanceTemplate" => {
            "page_id" => "UUID",
            "template_id" => "UUID",
            "include" => "String",
    },
    "v2.UpdateMaintenanceTemplate" => {
            "page_id" => "UUID",
            "template_id" => "UUID",
            "include" => "String",
            "body" => "PatchMaintenanceTemplateRequest",
    },
    "v2.CreateMaintenance" => {
            "page_id" => "UUID",
            "notify_subscribers" => "Boolean",
            "include" => "String",
            "body" => "CreateMaintenanceRequest",
    },
    "v2.CreateBackfilledMaintenance" => {
            "include" => "String",
            "page_id" => "UUID",
            "body" => "CreateBackfilledMaintenanceRequest",
    },
    "v2.GetMaintenance" => {
            "page_id" => "UUID",
            "maintenance_id" => "UUID",
            "include" => "String",
    },
    "v2.UpdateMaintenance" => {
            "page_id" => "UUID",
            "notify_subscribers" => "Boolean",
            "maintenance_id" => "UUID",
            "include" => "String",
            "body" => "PatchMaintenanceRequest",
    },
    "v2.PatchMaintenanceUpdate" => {
            "page_id" => "UUID",
            "maintenance_id" => "UUID",
            "update_id" => "UUID",
            "body" => "PatchMaintenanceUpdateRequest",
    },
    "v2.PublishStatusPage" => {
            "page_id" => "UUID",
    },
    "v2.UnpublishStatusPage" => {
            "page_id" => "UUID",
    },
    "v2.GetStegadographyWidgets" => {
            "image" => "File",
    },
    "v2.GetApiMultistepSubtests" => {
            "public_id" => "String",
    },
    "v2.GetApiMultistepSubtestParents" => {
            "public_id" => "String",
    },
    "v2.ListSyntheticsDowntimes" => {
            "filter_test_ids" => "String",
            "filter_active" => "String",
    },
    "v2.CreateSyntheticsDowntime" => {
            "body" => "SyntheticsDowntimeRequest",
    },
    "v2.DeleteSyntheticsDowntime" => {
            "downtime_id" => "String",
    },
    "v2.GetSyntheticsDowntime" => {
            "downtime_id" => "String",
    },
    "v2.UpdateSyntheticsDowntime" => {
            "downtime_id" => "String",
            "body" => "SyntheticsDowntimeRequest",
    },
    "v2.RemoveTestFromSyntheticsDowntime" => {
            "downtime_id" => "String",
            "test_id" => "String",
    },
    "v2.AddTestToSyntheticsDowntime" => {
            "downtime_id" => "String",
            "test_id" => "String",
    },
    "v2.SetOnDemandConcurrencyCap" => {
            "body" => "OnDemandConcurrencyCapAttributes",
    },
    "v2.CreateSyntheticsSuite" => {
            "body" => "SuiteCreateEditRequest",
    },
    "v2.DeleteSyntheticsSuites" => {
            "body" => "DeletedSuitesRequestDeleteRequest",
    },
    "v2.SearchSuites" => {
            "query" => "String",
            "sort" => "String",
            "facets_only" => "Boolean",
            "start" => "Integer",
            "count" => "Integer",
    },
    "v2.GetSyntheticsSuite" => {
            "public_id" => "String",
    },
    "v2.EditSyntheticsSuite" => {
            "public_id" => "String",
            "body" => "SuiteCreateEditRequest",
    },
    "v2.PatchTestSuite" => {
            "public_id" => "String",
            "body" => "SuiteJsonPatchRequest",
    },
    "v2.ListSyntheticsBrowserTestLatestResults" => {
            "public_id" => "String",
            "from_ts" => "Integer",
            "to_ts" => "Integer",
            "status" => "SyntheticsTestResultStatus",
            "run_type" => "SyntheticsTestResultRunType",
            "probe_dc" => "Array<String>",
            "device_id" => "Array<String>",
    },
    "v2.GetSyntheticsBrowserTestResult" => {
            "public_id" => "String",
            "result_id" => "String",
            "event_id" => "String",
            "timestamp" => "Integer",
    },
    "v2.DeleteSyntheticsTests" => {
            "body" => "DeletedTestsRequestDeleteRequest",
    },
    "v2.GetSyntheticsFastTestResult" => {
            "id" => "String",
    },
    "v2.CreateSyntheticsNetworkTest" => {
            "body" => "SyntheticsNetworkTestEditRequest",
    },
    "v2.GetSyntheticsNetworkTest" => {
            "public_id" => "String",
    },
    "v2.UpdateSyntheticsNetworkTest" => {
            "public_id" => "String",
            "body" => "SyntheticsNetworkTestEditRequest",
    },
    "v2.PollSyntheticsTestResults" => {
            "result_ids" => "String",
    },
    "v2.GetTestFileDownloadUrl" => {
            "public_id" => "String",
            "body" => "SyntheticsTestFileDownloadRequest",
    },
    "v2.GetTestFileMultipartPresignedUrls" => {
            "public_id" => "String",
            "body" => "SyntheticsTestFileMultipartPresignedUrlsRequest",
    },
    "v2.AbortTestFileMultipartUpload" => {
            "public_id" => "String",
            "body" => "SyntheticsTestFileAbortMultipartUploadRequest",
    },
    "v2.CompleteTestFileMultipartUpload" => {
            "public_id" => "String",
            "body" => "SyntheticsTestFileCompleteMultipartUploadRequest",
    },
    "v2.GetTestParentSuites" => {
            "public_id" => "String",
    },
    "v2.ListSyntheticsTestLatestResults" => {
            "public_id" => "String",
            "from_ts" => "Integer",
            "to_ts" => "Integer",
            "status" => "SyntheticsTestResultStatus",
            "run_type" => "SyntheticsTestResultRunType",
            "probe_dc" => "Array<String>",
            "device_id" => "Array<String>",
    },
    "v2.GetSyntheticsTestResult" => {
            "public_id" => "String",
            "result_id" => "String",
            "event_id" => "String",
            "timestamp" => "Integer",
    },
    "v2.ListSyntheticsTestVersions" => {
            "public_id" => "String",
            "last_version_number" => "Integer",
            "limit" => "Integer",
    },
    "v2.GetSyntheticsTestVersion" => {
            "public_id" => "String",
            "version_number" => "Integer",
            "include_change_metadata" => "Boolean",
            "only_check_existence" => "Boolean",
    },
    "v2.PatchGlobalVariable" => {
            "variable_id" => "String",
            "body" => "GlobalVariableJsonPatchRequest",
    },
    "v2.ListTeams" => {
            "page_number" => "Integer",
            "page_size" => "Integer",
            "sort" => "ListTeamsSort",
            "include" => "Array<ListTeamsInclude>",
            "filter_keyword" => "String",
            "filter_me" => "Boolean",
            "fields_team" => "Array<TeamsField>",
    },
    "v2.CreateTeam" => {
            "body" => "TeamCreateRequest",
    },
    "v2.ListTeamHierarchyLinks" => {
            "page_number" => "Integer",
            "page_size" => "Integer",
            "filter_parent_team" => "String",
            "filter_sub_team" => "String",
    },
    "v2.AddTeamHierarchyLink" => {
            "body" => "TeamHierarchyLinkCreateRequest",
    },
    "v2.RemoveTeamHierarchyLink" => {
            "link_id" => "String",
    },
    "v2.GetTeamHierarchyLink" => {
            "link_id" => "String",
    },
    "v2.DeleteTeamConnections" => {
            "body" => "TeamConnectionDeleteRequest",
    },
    "v2.ListTeamConnections" => {
            "page_size" => "Integer",
            "page_number" => "Integer",
            "filter_sources" => "Array<String>",
            "filter_team_ids" => "Array<String>",
            "filter_connected_team_ids" => "Array<String>",
            "filter_connection_ids" => "Array<String>",
    },
    "v2.CreateTeamConnections" => {
            "body" => "TeamConnectionCreateRequest",
    },
    "v2.GetTeamSync" => {
            "filter_source" => "TeamSyncAttributesSource",
    },
    "v2.SyncTeams" => {
            "body" => "TeamSyncRequest",
    },
    "v2.ListMemberTeams" => {
            "super_team_id" => "String",
            "page_size" => "Integer",
            "page_number" => "Integer",
            "fields_team" => "Array<TeamsField>",
    },
    "v2.AddMemberTeam" => {
            "super_team_id" => "String",
            "body" => "AddMemberTeamRequest",
    },
    "v2.RemoveMemberTeam" => {
            "super_team_id" => "String",
            "member_team_id" => "String",
    },
    "v2.DeleteTeam" => {
            "team_id" => "String",
    },
    "v2.GetTeam" => {
            "team_id" => "String",
    },
    "v2.UpdateTeam" => {
            "team_id" => "String",
            "body" => "TeamUpdateRequest",
    },
    "v2.GetTeamLinks" => {
            "team_id" => "String",
    },
    "v2.CreateTeamLink" => {
            "team_id" => "String",
            "body" => "TeamLinkCreateRequest",
    },
    "v2.DeleteTeamLink" => {
            "team_id" => "String",
            "link_id" => "String",
    },
    "v2.GetTeamLink" => {
            "team_id" => "String",
            "link_id" => "String",
    },
    "v2.UpdateTeamLink" => {
            "team_id" => "String",
            "link_id" => "String",
            "body" => "TeamLinkCreateRequest",
    },
    "v2.ListTeamHierarchyMembers" => {
            "team_id" => "String",
            "filter_is_direct_only" => "Boolean",
            "filter_include_service_accounts" => "Boolean",
            "filter_keyword" => "String",
            "include" => "String",
            "sort" => "String",
            "page_number" => "Integer",
            "page_size" => "Integer",
    },
    "v2.GetTeamMemberships" => {
            "team_id" => "String",
            "page_size" => "Integer",
            "page_number" => "Integer",
            "sort" => "GetTeamMembershipsSort",
            "filter_keyword" => "String",
    },
    "v2.CreateTeamMembership" => {
            "team_id" => "String",
            "body" => "UserTeamRequest",
    },
    "v2.DeleteTeamMembership" => {
            "team_id" => "String",
            "user_id" => "String",
    },
    "v2.UpdateTeamMembership" => {
            "team_id" => "String",
            "user_id" => "String",
            "body" => "UserTeamUpdateRequest",
    },
    "v2.GetTeamNotificationRules" => {
            "team_id" => "String",
    },
    "v2.CreateTeamNotificationRule" => {
            "team_id" => "String",
            "body" => "TeamNotificationRuleRequest",
    },
    "v2.DeleteTeamNotificationRule" => {
            "team_id" => "String",
            "rule_id" => "String",
    },
    "v2.GetTeamNotificationRule" => {
            "team_id" => "String",
            "rule_id" => "String",
    },
    "v2.UpdateTeamNotificationRule" => {
            "team_id" => "String",
            "rule_id" => "String",
            "body" => "TeamNotificationRuleRequest",
    },
    "v2.GetTeamPermissionSettings" => {
            "team_id" => "String",
    },
    "v2.UpdateTeamPermissionSetting" => {
            "team_id" => "String",
            "action" => "String",
            "body" => "TeamPermissionSettingUpdateRequest",
    },
    "v2.GetUserMemberships" => {
            "user_uuid" => "String",
    },
    "v2.CreateTimeseriesAnomalyInvestigation" => {
            "body" => "TimeseriesAnomalyInvestigationRequest",
    },
    "v2.ListUserAuthorizedClients" => {
            "page_size" => "Integer",
            "page_number" => "Integer",
            "filter" => "String",
            "filter_disabled" => "String",
            "include" => "String",
    },
    "v2.DeleteUserAuthorizedClientsByClient" => {
            "client_id" => "String",
    },
    "v2.DeleteUserAuthorizedClient" => {
            "user_authorized_client_id" => "String",
    },
    "v2.GetUserAuthorizedClient" => {
            "user_authorized_client_id" => "String",
    },
    "v2.ListWebIntegrationAccounts" => {
            "integration_name" => "String",
    },
    "v2.CreateWebIntegrationAccount" => {
            "integration_name" => "String",
            "body" => "WebIntegrationAccountCreateRequest",
    },
    "v2.DeleteWebIntegrationAccount" => {
            "integration_name" => "String",
            "account_id" => "String",
    },
    "v2.GetWebIntegrationAccount" => {
            "integration_name" => "String",
            "account_id" => "String",
    },
    "v2.UpdateWebIntegrationAccount" => {
            "integration_name" => "String",
            "account_id" => "String",
            "body" => "WebIntegrationAccountUpdateRequest",
    },
    "v2.SearchWidgets" => {
            "experience_type" => "WidgetExperienceType",
            "filter_widget_type" => "WidgetType",
            "filter_creator_handle" => "String",
            "filter_is_favorited" => "Boolean",
            "filter_title" => "String",
            "filter_tags" => "String",
            "sort" => "String",
            "page_number" => "Integer",
            "page_size" => "Integer",
    },
    "v2.CreateWidget" => {
            "experience_type" => "WidgetExperienceType",
            "body" => "CreateOrUpdateWidgetRequest",
    },
    "v2.DeleteWidget" => {
            "experience_type" => "WidgetExperienceType",
            "uuid" => "UUID",
    },
    "v2.GetWidget" => {
            "experience_type" => "WidgetExperienceType",
            "uuid" => "UUID",
    },
    "v2.UpdateWidget" => {
            "experience_type" => "WidgetExperienceType",
            "uuid" => "UUID",
            "body" => "CreateOrUpdateWidgetRequest",
    },
    "v2.CreateAWSCloudAuthIntakeMapping" => {
            "body" => "AWSCloudAuthIntakeMappingCreateRequest",
    },
    "v2.DeleteAWSCloudAuthIntakeMapping" => {
            "intake_mapping_id" => "String",
    },
    "v2.GetAWSCloudAuthIntakeMapping" => {
            "intake_mapping_id" => "String",
    },
    "v2.UpdateAWSCloudAuthIntakeMapping" => {
            "intake_mapping_id" => "String",
            "body" => "AWSCloudAuthIntakeMappingUpdateRequest",
    },
    "v2.CreateAWSCloudAuthPersonaMapping" => {
            "body" => "AWSCloudAuthPersonaMappingCreateRequest",
    },
    "v2.DeleteAWSCloudAuthPersonaMapping" => {
            "persona_mapping_id" => "String",
    },
    "v2.GetAWSCloudAuthPersonaMapping" => {
            "persona_mapping_id" => "String",
    },
    "v2.CreateGitHubCloudAuthIntakeMapping" => {
            "body" => "GitHubCloudAuthIntakeMappingCreateRequest",
    },
    "v2.DeleteGitHubCloudAuthIntakeMapping" => {
            "intake_mapping_id" => "String",
    },
    "v2.GetGitHubCloudAuthIntakeMapping" => {
            "intake_mapping_id" => "String",
    },
    "v2.CreateGitHubCloudAuthPersonaMapping" => {
            "body" => "GitHubCloudAuthPersonaMappingCreateRequest",
    },
    "v2.DeleteGitHubCloudAuthPersonaMapping" => {
            "persona_mapping_id" => "String",
    },
    "v2.GetGitHubCloudAuthPersonaMapping" => {
            "persona_mapping_id" => "String",
    },
    "v2.CreateOIDCCloudAuthIntakeMapping" => {
            "body" => "OIDCCloudAuthIntakeMappingCreateRequest",
    },
    "v2.DeleteOIDCCloudAuthIntakeMapping" => {
            "intake_mapping_id" => "UUID",
    },
    "v2.GetOIDCCloudAuthIntakeMapping" => {
            "intake_mapping_id" => "UUID",
    },
    "v2.CreateOIDCCloudAuthPersonaMapping" => {
            "body" => "OIDCCloudAuthPersonaMappingCreateRequest",
    },
    "v2.DeleteOIDCCloudAuthPersonaMapping" => {
            "persona_mapping_id" => "UUID",
    },
    "v2.GetOIDCCloudAuthPersonaMapping" => {
            "persona_mapping_id" => "UUID",
    },
    "v2.CreateOIDCCloudAuthProvider" => {
            "body" => "OIDCCloudAuthProviderCreateRequest",
    },
    "v2.DeleteOIDCCloudAuthProvider" => {
            "provider_id" => "UUID",
    },
    "v2.GetOIDCCloudAuthProvider" => {
            "provider_id" => "UUID",
    },
    "v2.CreateTerraformCloudAuthPersonaMapping" => {
            "body" => "TerraformCloudAuthPersonaMappingCreateRequest",
    },
    "v2.DeleteTerraformCloudAuthPersonaMapping" => {
            "persona_mapping_id" => "String",
    },
    "v2.GetTerraformCloudAuthPersonaMapping" => {
            "persona_mapping_id" => "String",
    },
    "v2.ListWorkflows" => {
            "limit" => "Integer",
            "page" => "Integer",
            "sort" => "String",
            "filter_query" => "String",
            "filter_search" => "String",
            "filter_trigger_ids" => "Array<String>",
            "filter_include_unpublished" => "Boolean",
            "filter_include_specs" => "Boolean",
    },
    "v2.CreateWorkflow" => {
            "body" => "CreateWorkflowRequest",
    },
    "v2.DeleteWorkflow" => {
            "workflow_id" => "String",
    },
    "v2.GetWorkflow" => {
            "workflow_id" => "String",
    },
    "v2.UpdateWorkflow" => {
            "workflow_id" => "String",
            "body" => "UpdateWorkflowRequest",
    },
    "v2.ListWorkflowInstances" => {
            "workflow_id" => "String",
            "page_size" => "Integer",
            "page_number" => "Integer",
    },
    "v2.CreateWorkflowInstance" => {
            "workflow_id" => "String",
            "body" => "WorkflowInstanceCreateRequest",
    },
    "v2.GetWorkflowInstance" => {
            "workflow_id" => "String",
            "instance_id" => "String",
    },
    "v2.CancelWorkflowInstance" => {
            "workflow_id" => "String",
            "instance_id" => "String",
    },
}