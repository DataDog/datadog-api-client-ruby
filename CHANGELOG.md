# CHANGELOG

## 2.63.0/2026-12-17

### Fixed
* Document cloud configuration read permissions on entity prerequisite endpoints [#4506](https://github.com/DataDog/datadog-api-client-ruby/pull/4506)
* Add from and to query parameters to AggregateCases [#4490](https://github.com/DataDog/datadog-api-client-ruby/pull/4490)
* Make name optional in APIKeyUpdateAttributes [#4468](https://github.com/DataDog/datadog-api-client-ruby/pull/4468)
* Use JSONAPIErrorResponse for 400 and 404 responses on key and token endpoints [#4461](https://github.com/DataDog/datadog-api-client-ruby/pull/4461)
* Align API key and service account token request schemas with keys-public [#4460](https://github.com/DataDog/datadog-api-client-ruby/pull/4460)
* Document 409 Conflict on CreateRUMApplication [#4436](https://github.com/DataDog/datadog-api-client-ruby/pull/4436)
* Update RUM Performance Timeseries docs [#4431](https://github.com/DataDog/datadog-api-client-ruby/pull/4431)
* Document more Application Security WAF behaviour as served [#4429](https://github.com/DataDog/datadog-api-client-ruby/pull/4429)
* Remove a stray space in the RetentionFilterWithoutAttributes description [#4411](https://github.com/DataDog/datadog-api-client-ruby/pull/4411)
* Document 400 on the WAF policy DELETE for Datadog-managed policies [#4410](https://github.com/DataDog/datadog-api-client-ruby/pull/4410)
* Remove ListMetricMetadata 5xx responses and qualify omitted metrics [#4409](https://github.com/DataDog/datadog-api-client-ruby/pull/4409)
* Publish dem_journey_write on RUM operation strong link writes [#4399](https://github.com/DataDog/datadog-api-client-ruby/pull/4399)
* Document 500 and 503 responses for ListMetricMetadata [#4395](https://github.com/DataDog/datadog-api-client-ruby/pull/4395)
* Fix x-permission on critical asset operations [#4393](https://github.com/DataDog/datadog-api-client-ruby/pull/4393)
* Add recurrence.end and deprecate until in Synthetics downtime response [#4355](https://github.com/DataDog/datadog-api-client-ruby/pull/4355)
* Fix validate response organization UUID drift [#4349](https://github.com/DataDog/datadog-api-client-ruby/pull/4349)
* Fix inaccurate RUM API descriptions and examples [#4339](https://github.com/DataDog/datadog-api-client-ruby/pull/4339)
* Document postmortem attachment cells as Notebooks API cells [#4332](https://github.com/DataDog/datadog-api-client-ruby/pull/4332)
* Add per-site On-Call host note to On-Call Paging API intro [#4331](https://github.com/DataDog/datadog-api-client-ruby/pull/4331)
* Fix Containers, Container Images and Processes response schemas to match live responses [#4321](https://github.com/DataDog/datadog-api-client-ruby/pull/4321)
* Add operation and execution_context RUM retention filter event types [#4318](https://github.com/DataDog/datadog-api-client-ruby/pull/4318)
* Document the SIEM Entities permissions of the integration config endpoints [#4305](https://github.com/DataDog/datadog-api-client-ruby/pull/4305)
* Use JSONAPIErrorResponse for 429 TooManyRequestsResponse schemas [#4291](https://github.com/DataDog/datadog-api-client-ruby/pull/4291)
* Fix OpenAPI spec drift on ListEntityRiskScores [#4276](https://github.com/DataDog/datadog-api-client-ruby/pull/4276)
* Fix listSecurityMonitoringRules response drift [#4271](https://github.com/DataDog/datadog-api-client-ruby/pull/4271)
* Fix the 403 response schema for feature flag history [#4246](https://github.com/DataDog/datadog-api-client-ruby/pull/4246)

### Changed
* Add expiry to AI Gateway model groups [#4498](https://github.com/DataDog/datadog-api-client-ruby/pull/4498)
* Document template_id on Work Management Jira and ServiceNow ticket creation [#4447](https://github.com/DataDog/datadog-api-client-ruby/pull/4447)
* Update Work Management project settings and automation rules for integration templates [#4446](https://github.com/DataDog/datadog-api-client-ruby/pull/4446)
* Document actions permission and remove blocking attribute on CSM Threats agent rules [#4432](https://github.com/DataDog/datadog-api-client-ruby/pull/4432)
* Document 404 response of GetRumQuotaConfig [#4430](https://github.com/DataDog/datadog-api-client-ruby/pull/4430)
* Document the 10,000-group limit for RUM aggregate group-by [#4421](https://github.com/DataDog/datadog-api-client-ruby/pull/4421)
* Allow changing an AI Gateway budget's scope [#4418](https://github.com/DataDog/datadog-api-client-ruby/pull/4418)
* [WIF-195] Generate the standard-library-only Go auth/oidc/token package [#4407](https://github.com/DataDog/datadog-api-client-ruby/pull/4407)
* Graduate Agent Observability custom evaluator config endpoints to /api/v2 [#4374](https://github.com/DataDog/datadog-api-client-ruby/pull/4374)
* Fix arm-api spec drift for ServerlessFunctionCode asset type and SBOM metadata bom-ref [#4371](https://github.com/DataDog/datadog-api-client-ruby/pull/4371)
* Type RUM application IDs as UUID [#4360](https://github.com/DataDog/datadog-api-client-ruby/pull/4360)
* Add time windows and projection to cost recommendations search [#4344](https://github.com/DataDog/datadog-api-client-ruby/pull/4344)
* Document Application Security WAF custom rules, exclusion filters and policies as served [#4285](https://github.com/DataDog/datadog-api-client-ruby/pull/4285)
* Mark RUM source maps endpoints as stable and opt-in into pup [#4269](https://github.com/DataDog/datadog-api-client-ruby/pull/4269)
* Enable RUM managed archives and retention quotas BDD scenarios [#4268](https://github.com/DataDog/datadog-api-client-ruby/pull/4268)
* Uppercase RUM acronym in tags, operationIds and schemas [#4182](https://github.com/DataDog/datadog-api-client-ruby/pull/4182)

### Added
* Add dynamic_recipients to Monitor Notification Rule [#4497](https://github.com/DataDog/datadog-api-client-ruby/pull/4497)
* Promote team hierarchy members endpoint to general availability [#4495](https://github.com/DataDog/datadog-api-client-ruby/pull/4495)
* Add xsiam destination to Observability Pipelines spec [#4494](https://github.com/DataDog/datadog-api-client-ruby/pull/4494)
* Add metric tag aggregation rule and estimate endpoints in preview [#4493](https://github.com/DataDog/datadog-api-client-ruby/pull/4493)
* Add request header selection to Observability Pipelines HTTP server and OpenTelemetry sources [#4491](https://github.com/DataDog/datadog-api-client-ruby/pull/4491)
* Document On-Call team routing transformations [#4489](https://github.com/DataDog/datadog-api-client-ruby/pull/4489)
* Add AI Guard filter type to APM retention filters [#4481](https://github.com/DataDog/datadog-api-client-ruby/pull/4481)
* Add Preview Fleet Automation configuration policy v2 API [#4478](https://github.com/DataDog/datadog-api-client-ruby/pull/4478)
* Add Integration Accounts v2 API for Azure OpenAI [#4474](https://github.com/DataDog/datadog-api-client-ruby/pull/4474)
* Document recommendation in the deployment gate evaluation result [#4473](https://github.com/DataDog/datadog-api-client-ruby/pull/4473)
* Document hosts resource in APIKeyResponseIncludedItem [#4467](https://github.com/DataDog/datadog-api-client-ruby/pull/4467)
* Add Telemetry Quotas API in Preview [#4459](https://github.com/DataDog/datadog-api-client-ruby/pull/4459)
* Add Application Security API data scanner endpoints in Preview [#4454](https://github.com/DataDog/datadog-api-client-ruby/pull/4454)
* Move Entity Risks /contributors endpoint into preview [#4453](https://github.com/DataDog/datadog-api-client-ruby/pull/4453)
* publish saved-filter archive API [#4452](https://github.com/DataDog/datadog-api-client-ruby/pull/4452)
* Add attributes on work item create and sync insight and custom attribute enums [#4451](https://github.com/DataDog/datadog-api-client-ruby/pull/4451)
* Add Integration Accounts v2 API for OpenAI Audit Logs [#4449](https://github.com/DataDog/datadog-api-client-ruby/pull/4449)
* Add GeoIP processing configuration endpoints [#4444](https://github.com/DataDog/datadog-api-client-ruby/pull/4444)
* Add the get remediation group endpoint as unstable [#4435](https://github.com/DataDog/datadog-api-client-ruby/pull/4435)
* Document root causes in the deployment gate evaluation result [#4434](https://github.com/DataDog/datadog-api-client-ruby/pull/4434)
* Make Event Pipelines API public with BDD scenarios [#4425](https://github.com/DataDog/datadog-api-client-ruby/pull/4425)
* Add AI Gateway budget restriction policies and private usage [#4423](https://github.com/DataDog/datadog-api-client-ruby/pull/4423)
* Add default_work_type_id to Work Management project schemas [#4415](https://github.com/DataDog/datadog-api-client-ruby/pull/4415)
* Declare work item fields, timeline content and statuses endpoint [#4414](https://github.com/DataDog/datadog-api-client-ruby/pull/4414)
* Add intake mapping workload capabilities and AWS intake mapping update endpoint [#4413](https://github.com/DataDog/datadog-api-client-ruby/pull/4413)
* Add Code Security to the Sensitive Data Scanner target group routes [#4405](https://github.com/DataDog/datadog-api-client-ruby/pull/4405)
* Publish the Bits Security Analyst situational knowledge API [#4398](https://github.com/DataDog/datadog-api-client-ruby/pull/4398)
* Publish the Bits Security Analyst global knowledge API [#4397](https://github.com/DataDog/datadog-api-client-ruby/pull/4397)
* Publish the Bits Security Analyst skills API [#4396](https://github.com/DataDog/datadog-api-client-ruby/pull/4396)
* Add retirement_date to AI Gateway model metadata [#4392](https://github.com/DataDog/datadog-api-client-ruby/pull/4392)
* Promote list and get On-Call teams operations to public [#4388](https://github.com/DataDog/datadog-api-client-ruby/pull/4388)
* Add fallback status codes to AI Gateway routing rules [#4387](https://github.com/DataDog/datadog-api-client-ruby/pull/4387)
* Add AWS managed policy validation endpoint [#4385](https://github.com/DataDog/datadog-api-client-ruby/pull/4385)
* Add metadata to LLMObsSpanEvaluationMetric [#4383](https://github.com/DataDog/datadog-api-client-ruby/pull/4383)
* Add intake mapping workload capabilities and AWS intake mapping update endpoint [#4382](https://github.com/DataDog/datadog-api-client-ruby/pull/4382)
* New endpoints for finding notification rules [#4381](https://github.com/DataDog/datadog-api-client-ruby/pull/4381)
* Add the cost recommendations aggregate endpoint [#4376](https://github.com/DataDog/datadog-api-client-ruby/pull/4376)
* Add Create a saved filter and List saved filters endpoints [#4367](https://github.com/DataDog/datadog-api-client-ruby/pull/4367)
* Add optional UI rendering metadata for Observability Pipelines [#4365](https://github.com/DataDog/datadog-api-client-ruby/pull/4365)
* Add the GPU Benchmarks API in Preview [#4359](https://github.com/DataDog/datadog-api-client-ruby/pull/4359)
* Add assertVideoPlaying as a new Synthetics browser step type [#4352](https://github.com/DataDog/datadog-api-client-ruby/pull/4352)
* Add cloud_run_job and cloud_run_worker_pool to GCP monitored resource types [#4350](https://github.com/DataDog/datadog-api-client-ruby/pull/4350)
* Add log coverage to Cloud SIEM batch migration resources [#4346](https://github.com/DataDog/datadog-api-client-ruby/pull/4346)
* Update documentation for Observability Pipelines CrowdStrike FDR visibility timeout setting [#4343](https://github.com/DataDog/datadog-api-client-ruby/pull/4343)
* Add new attributes to Bits Security Analyst investigations [#4341](https://github.com/DataDog/datadog-api-client-ruby/pull/4341)
* Generate Pup action execution policy commands [#4338](https://github.com/DataDog/datadog-api-client-ruby/pull/4338)
* Add periodic Kubernetes cluster autoscaling recommendations to public SDKs [#4337](https://github.com/DataDog/datadog-api-client-ruby/pull/4337)
* Add run_as to v2 downtime create/update and return it as user principals [#4333](https://github.com/DataDog/datadog-api-client-ruby/pull/4333)
* Document variants and Terraform attribution on feature flag updates [#4322](https://github.com/DataDog/datadog-api-client-ruby/pull/4322)
* Add Terraform ownership status to Feature Flags environment responses [#4316](https://github.com/DataDog/datadog-api-client-ruby/pull/4316)
* Add bundle_config.enabled to Monitor Notification Rule [#4314](https://github.com/DataDog/datadog-api-client-ruby/pull/4314)
* Publish stable RUM session timeseries API with Code Exec and Pup [#4307](https://github.com/DataDog/datadog-api-client-ruby/pull/4307)
* Promote the RUM retention filter suggestions API from private to public [#4286](https://github.com/DataDog/datadog-api-client-ruby/pull/4286)
* Add AI Guard to the Sensitive Data Scanner target group routes [#4270](https://github.com/DataDog/datadog-api-client-ruby/pull/4270)
* Document generated metrics in the Get a list of metrics response [#4256](https://github.com/DataDog/datadog-api-client-ruby/pull/4256)
* Add score direction to Agent Observability experiment metrics [#4235](https://github.com/DataDog/datadog-api-client-ruby/pull/4235)
* Add Integration Accounts v2 API for OpenAI Usage and Costs [#4224](https://github.com/DataDog/datadog-api-client-ruby/pull/4224)
* Add Integration Accounts v2 API for OpenAI Model Inference [#4223](https://github.com/DataDog/datadog-api-client-ruby/pull/4223)
* Add ListMetricMetadata endpoint GET /api/v2/metrics/metadata as a preview [#4201](https://github.com/DataDog/datadog-api-client-ruby/pull/4201)
* Add Bits Security Analyst investigation create endpoint [#4190](https://github.com/DataDog/datadog-api-client-ruby/pull/4190)
* Add bits_deployment_analysis Deployment Gates rule type [#4154](https://github.com/DataDog/datadog-api-client-ruby/pull/4154)
* Add project_filter_configs to v2 GCP API [#4125](https://github.com/DataDog/datadog-api-client-ruby/pull/4125)
* Document Feature Flag updates and approvals [#4118](https://github.com/DataDog/datadog-api-client-ruby/pull/4118)

### Removed
* Remove retired Usage Metering hourly and custom reports endpoints [#4464](https://github.com/DataDog/datadog-api-client-ruby/pull/4464)
* Remove deprecated Change Management API [#4370](https://github.com/DataDog/datadog-api-client-ruby/pull/4370)

### Deprecated
* Move the sunset of the legacy Workload Protection agent rule read endpoints to 2026-12-16 [#4384](https://github.com/DataDog/datadog-api-client-ruby/pull/4384)
* Retain deprecated per-run alerting fields and document enablement [#4354](https://github.com/DataDog/datadog-api-client-ruby/pull/4354)

## 2.62.0/2026-12-08

### Fixed
* Support AWS and Azure execution policy models [#4312](https://github.com/DataDog/datadog-api-client-ruby/pull/4312)
* Allow implicit set keys in UpdateDatastoreItem item_changes [#4309](https://github.com/DataDog/datadog-api-client-ruby/pull/4309)
* Correct IoC Explorer error response schemas [#4303](https://github.com/DataDog/datadog-api-client-ruby/pull/4303)
* Clarify scan-size estimation in the Archive Search overview [#4301](https://github.com/DataDog/datadog-api-client-ruby/pull/4301)
* Clarify scan-size estimation for Create an Archive Search [#4300](https://github.com/DataDog/datadog-api-client-ruby/pull/4300)
* Match postmortem template timestamp fields to the API response [#4298](https://github.com/DataDog/datadog-api-client-ruby/pull/4298)
* Fix advertised Journey API permissions [#4297](https://github.com/DataDog/datadog-api-client-ruby/pull/4297)
* CCM Align budget identifiers and nested anomaly validation [#4275](https://github.com/DataDog/datadog-api-client-ruby/pull/4275)
* Enable RUM teams ownership BDD scenarios and drop unreachable batch 409 [#4265](https://github.com/DataDog/datadog-api-client-ruby/pull/4265)
* Document type measure for RUM aggregate sort and same type computes [#4261](https://github.com/DataDog/datadog-api-client-ruby/pull/4261)
* Document permissions for Workload Protection agent rule and policy endpoints [#4239](https://github.com/DataDog/datadog-api-client-ruby/pull/4239)
* Document historical job definition fields returned by SIEM historical jobs API [#4237](https://github.com/DataDog/datadog-api-client-ruby/pull/4237)
* Add hasCase and cases to security signal triage update response [#4236](https://github.com/DataDog/datadog-api-client-ruby/pull/4236)
* Fix Cloud Cost Management commitments response schemas [#4234](https://github.com/DataDog/datadog-api-client-ruby/pull/4234)
* Improve token descriptions for Claude Compliance, ChatGPT Enterprise, and OpenAI Codex [#4231](https://github.com/DataDog/datadog-api-client-ruby/pull/4231)
* Document permissions on Product Analytics audience operations [#4230](https://github.com/DataDog/datadog-api-client-ruby/pull/4230)
* Fix Work Management API permission metadata [#4218](https://github.com/DataDog/datadog-api-client-ruby/pull/4218)
* Document extra fields in cost recommendations [#4217](https://github.com/DataDog/datadog-api-client-ruby/pull/4217)
* Add RUM API permissions for operation strong links and sdk remote config [#4207](https://github.com/DataDog/datadog-api-client-ruby/pull/4207)
* Document RUM retention filter metadata and undo created filters in BDD tests [#4205](https://github.com/DataDog/datadog-api-client-ruby/pull/4205)
* Mark metric volume attributes as nullable in ListVolumesByMetricName [#4199](https://github.com/DataDog/datadog-api-client-ruby/pull/4199)
* Fix CSM Threats agent rule error response schemas [#4198](https://github.com/DataDog/datadog-api-client-ruby/pull/4198)
* Document QueryAggregatedWaterfall input bounds and response caps [#4196](https://github.com/DataDog/datadog-api-client-ruby/pull/4196)
* Document QueryAggregatedLongTasks input bounds and response types [#4195](https://github.com/DataDog/datadog-api-client-ruby/pull/4195)
* Document rum-query insight criteria bounds [#4185](https://github.com/DataDog/datadog-api-client-ruby/pull/4185)
* Fix 400 and 404 error schemas for Integration Accounts v2 APIs [#4179](https://github.com/DataDog/datadog-api-client-ruby/pull/4179)
* Document Custom Costs ai_provider, preview reason and error format [#4174](https://github.com/DataDog/datadog-api-client-ruby/pull/4174)
* Allow null fields in the GetMetricMetadata response [#4170](https://github.com/DataDog/datadog-api-client-ruby/pull/4170)
* Document the required Seats API user access scope [#4168](https://github.com/DataDog/datadog-api-client-ruby/pull/4168)
* Align Tag Rules API documentation with backend behavior [#4150](https://github.com/DataDog/datadog-api-client-ruby/pull/4150)
* Use a valid PNG in status page image examples [#4144](https://github.com/DataDog/datadog-api-client-ruby/pull/4144)
* Add missing fields to OCI tenancy config response schema [#4121](https://github.com/DataDog/datadog-api-client-ruby/pull/4121)
* Document 409 Conflict response on Logs Pipelines write endpoints [#4119](https://github.com/DataDog/datadog-api-client-ruby/pull/4119)
* Document cost onboarding fields and fix timestamp and query schemas [#4109](https://github.com/DataDog/datadog-api-client-ruby/pull/4109)
* Correct Observability Pipelines schema drift [#4081](https://github.com/DataDog/datadog-api-client-ruby/pull/4081)
* Fix On-Call notification channel response metadata [#4078](https://github.com/DataDog/datadog-api-client-ruby/pull/4078)
* Fix GetBudget error response schema to JSONAPI errors [#4071](https://github.com/DataDog/datadog-api-client-ruby/pull/4071)
* Fix rum-audience-management spec drift against service behavior [#4068](https://github.com/DataDog/datadog-api-client-ruby/pull/4068)
* Fix GetCommitments CommitmentList response schema [#4064](https://github.com/DataDog/datadog-api-client-ruby/pull/4064)
* Fix LLM Obs custom evaluator provider names and add deterministic provider [#4058](https://github.com/DataDog/datadog-api-client-ruby/pull/4058)
* Fix request examples and document request validation for cost recommendations search [#4057](https://github.com/DataDog/datadog-api-client-ruby/pull/4057)
* Document RUM-based metrics API behavior and constraints [#4049](https://github.com/DataDog/datadog-api-client-ruby/pull/4049)
* Fix Feature Flags variant request and response schemas [#4047](https://github.com/DataDog/datadog-api-client-ruby/pull/4047)
* Document errors and page size limits for cost recommendations search [#4040](https://github.com/DataDog/datadog-api-client-ruby/pull/4040)
* Document RUM applications, events and aggregate endpoints [#4034](https://github.com/DataDog/datadog-api-client-ruby/pull/4034)
* Use WIF URLs for cloud authentication mappings [#4030](https://github.com/DataDog/datadog-api-client-ruby/pull/4030)
* Do not default metric aggregation in API clients [#4025](https://github.com/DataDog/datadog-api-client-ruby/pull/4025)
* Align RUM operations spec with responses [#4024](https://github.com/DataDog/datadog-api-client-ruby/pull/4024)
* Fix GetTraceByID include_fields example to use resource instead of resource_name [#4018](https://github.com/DataDog/datadog-api-client-ruby/pull/4018)
* Fix static analysis analyze request and custom rule response spec drift [#4015](https://github.com/DataDog/datadog-api-client-ruby/pull/4015)
* Align RUM applications and events spec with responses [#4009](https://github.com/DataDog/datadog-api-client-ruby/pull/4009)
* Document sourcemaps symbol_type and debug_id lookup [#4007](https://github.com/DataDog/datadog-api-client-ruby/pull/4007)
* Add missing Org Connection connection types to API specs  [#4005](https://github.com/DataDog/datadog-api-client-ruby/pull/4005)
* Document role template permission relationship in List Role Templates API  [#4003](https://github.com/DataDog/datadog-api-client-ruby/pull/4003)
* Document Processes API time window, retention, and filter semantics [#3989](https://github.com/DataDog/datadog-api-client-ruby/pull/3989)
* Fix NDM listdevices response spec drift [#3983](https://github.com/DataDog/datadog-api-client-ruby/pull/3983)
* Correct logs search maximum page size to 5000 [#3976](https://github.com/DataDog/datadog-api-client-ruby/pull/3976)
* Document missing response fields for the v1 Query timeseries points endpoint [#3975](https://github.com/DataDog/datadog-api-client-ruby/pull/3975)
* Document requestId in v1 logs search responses [#3967](https://github.com/DataDog/datadog-api-client-ruby/pull/3967)
* Validate all source map response kinds with exclusive variants [#3960](https://github.com/DataDog/datadog-api-client-ruby/pull/3960)
* Accept WASM and Portable PDB source map kinds [#3959](https://github.com/DataDog/datadog-api-client-ruby/pull/3959)
* Remove discriminator and anyOf usage [#3952](https://github.com/DataDog/datadog-api-client-ruby/pull/3952)
* Fix documented permissions for AWS CCM config mutations [#3949](https://github.com/DataDog/datadog-api-client-ruby/pull/3949)

### Added
* Add results_url to the Archive Search response [#4306](https://github.com/DataDog/datadog-api-client-ruby/pull/4306)
* Document the lifecycle include of the error tracking issue API [#4294](https://github.com/DataDog/datadog-api-client-ruby/pull/4294)
* Document the cloud VM grouping definition in the search remediation groups endpoint [#4292](https://github.com/DataDog/datadog-api-client-ruby/pull/4292)
* Document Deployment Gates rule evidence fields and ignore internal request fields [#4283](https://github.com/DataDog/datadog-api-client-ruby/pull/4283)
* Add Code Security IaC custom rules Public API [#4282](https://github.com/DataDog/datadog-api-client-ruby/pull/4282)
* Add preview Custom OIDC intake mapping APIs [#4280](https://github.com/DataDog/datadog-api-client-ruby/pull/4280)
* Add `cud_metadata_config` to Google Cloud Usage Cost config create and update requests [#4277](https://github.com/DataDog/datadog-api-client-ruby/pull/4277)
* Document insights on Case Management work item create and read [#4272](https://github.com/DataDog/datadog-api-client-ruby/pull/4272)
* Add AI Gateway model update and delete endpoints that take the canonical ID as a query parameter [#4255](https://github.com/DataDog/datadog-api-client-ruby/pull/4255)
* Add subject authorization settings to Feature Flag environments [#4254](https://github.com/DataDog/datadog-api-client-ruby/pull/4254)
* Remove the cloud VM grouping definition and document owners in the search remediation groups docs [#4245](https://github.com/DataDog/datadog-api-client-ruby/pull/4245)
* Add AI Gateway model pricing endpoints that take the canonical ID as a query parameter [#4244](https://github.com/DataDog/datadog-api-client-ruby/pull/4244)
* Mark Deployment Gates API endpoints as stable [#4242](https://github.com/DataDog/datadog-api-client-ruby/pull/4242)
* Add pagination to the Agent Health issues API and promote it to general availability [#4240](https://github.com/DataDog/datadog-api-client-ruby/pull/4240)
* Add Integration Accounts v2 API for GitHub Costs [#4232](https://github.com/DataDog/datadog-api-client-ruby/pull/4232)
* Document rate-limit headers on the shared 429 responses [#4229](https://github.com/DataDog/datadog-api-client-ruby/pull/4229)
* Add the search remediation groups endpoint as unstable [#4222](https://github.com/DataDog/datadog-api-client-ruby/pull/4222)
* Document denied_environments in the saved-filter 403 [#4215](https://github.com/DataDog/datadog-api-client-ruby/pull/4215)
* Add Model Lab project owner endpoints [#4213](https://github.com/DataDog/datadog-api-client-ruby/pull/4213)
* Add VRL sample and DD logs route name [#4212](https://github.com/DataDog/datadog-api-client-ruby/pull/4212)
* Add CrowdStrike FDR source to Observability Pipelines [#4211](https://github.com/DataDog/datadog-api-client-ruby/pull/4211)
* Add platform_settings.snowflake.warehouse to data quality monitor options [#4210](https://github.com/DataDog/datadog-api-client-ruby/pull/4210)
* Add Integration Accounts v2 API for Anthropic Usage and Costs [#4208](https://github.com/DataDog/datadog-api-client-ruby/pull/4208)
* Add optional color palette to scatterplot widget definition [#4206](https://github.com/DataDog/datadog-api-client-ruby/pull/4206)
* Publish HCP Terraform persona mapping API [#4203](https://github.com/DataDog/datadog-api-client-ruby/pull/4203)
* Add run_as to v2 downtime create/update and return it as user principals [#4202](https://github.com/DataDog/datadog-api-client-ruby/pull/4202)
* Add name to Observability Pipelines parse_grok include-based rules [#4200](https://github.com/DataDog/datadog-api-client-ruby/pull/4200)
* Document bucketing_mode on feature flag responses [#4197](https://github.com/DataDog/datadog-api-client-ruby/pull/4197)
* Add the bandit writes, lifecycle and policy history to the Experiments API [#4194](https://github.com/DataDog/datadog-api-client-ruby/pull/4194)
* Document rate-limit headers on the shared 429 responses [#4193](https://github.com/DataDog/datadog-api-client-ruby/pull/4193)
* Expose EVSI forecast context in experiment results [#4183](https://github.com/DataDog/datadog-api-client-ruby/pull/4183)
* Add Integration Accounts v2 API for Claude Compliance [#4181](https://github.com/DataDog/datadog-api-client-ruby/pull/4181)
* Add user outreach policy endpoints to the Bits Security Analyst API [#4180](https://github.com/DataDog/datadog-api-client-ruby/pull/4180)
* Add AWS IAM Identity Center entity context sync configurations [#4177](https://github.com/DataDog/datadog-api-client-ruby/pull/4177)
* Add Integration Accounts v2 API for CoreWeave [#4176](https://github.com/DataDog/datadog-api-client-ruby/pull/4176)
* Align the Agent Health issues list response schema with the implementation [#4172](https://github.com/DataDog/datadog-api-client-ruby/pull/4172)
* Add AI Gateway capture override permissions and hidden preview metadata [#4169](https://github.com/DataDog/datadog-api-client-ruby/pull/4169)
* Document mute fields in List indicators of compromise response [#4162](https://github.com/DataDog/datadog-api-client-ruby/pull/4162)
* Document AI Gateway budget, provider, and model catalog fields [#4161](https://github.com/DataDog/datadog-api-client-ruby/pull/4161)
* Document AI Gateway policy visibility and safe membership updates [#4160](https://github.com/DataDog/datadog-api-client-ruby/pull/4160)
* Document the SnoozeIssue preview endpoint for Error Tracking [#4156](https://github.com/DataDog/datadog-api-client-ruby/pull/4156)
* Add the bandit reads to the Experiments API [#4152](https://github.com/DataDog/datadog-api-client-ruby/pull/4152)
* Add per-flag coverage to Code Coverage summary responses [#4151](https://github.com/DataDog/datadog-api-client-ruby/pull/4151)
* Add Sensitive Data Scanner group endpoints for LLM Observability [#4148](https://github.com/DataDog/datadog-api-client-ruby/pull/4148)
* Document the GetIssueImpact preview endpoint for Error Tracking [#4147](https://github.com/DataDog/datadog-api-client-ruby/pull/4147)
* Add missing AI Gateway model operations [#4146](https://github.com/DataDog/datadog-api-client-ruby/pull/4146)
* Document oversized metric tag configuration errors [#4143](https://github.com/DataDog/datadog-api-client-ruby/pull/4143)
* Add dashboard archived_at timestamp to schema [#4142](https://github.com/DataDog/datadog-api-client-ruby/pull/4142)
* Register data product ownership routes privately [#4137](https://github.com/DataDog/datadog-api-client-ruby/pull/4137)
* Document min_cluster_size on LLM Observability topic discovery configs [#4136](https://github.com/DataDog/datadog-api-client-ruby/pull/4136)
* Add workload_hardening to security monitoring rule types [#4134](https://github.com/DataDog/datadog-api-client-ruby/pull/4134)
* Add POST /api/v2/on-call/pages/page_id/comments endpoint [#4131](https://github.com/DataDog/datadog-api-client-ruby/pull/4131)
* Accept native histogram types in metric tag configurations [#4130](https://github.com/DataDog/datadog-api-client-ruby/pull/4130)
* Expose Error Tracking usage in the billable summary [#4129](https://github.com/DataDog/datadog-api-client-ruby/pull/4129)
* Add the LLM Observability data source to monitor formula queries [#4127](https://github.com/DataDog/datadog-api-client-ruby/pull/4127)
* Add experiment holdouts to the Experiments API [#4126](https://github.com/DataDog/datadog-api-client-ruby/pull/4126)
* Add Integration Accounts v2 API for OpenAI Codex [#4124](https://github.com/DataDog/datadog-api-client-ruby/pull/4124)
* Add Integration Accounts v2 API for ChatGPT Enterprise [#4123](https://github.com/DataDog/datadog-api-client-ruby/pull/4123)
* Add Integration Accounts v2 API for Nebius Cloud [#4115](https://github.com/DataDog/datadog-api-client-ruby/pull/4115)
* Add endpoint to delete a Product Analytics user profile [#4114](https://github.com/DataDog/datadog-api-client-ruby/pull/4114)
* Document create-only usage quotas [#4110](https://github.com/DataDog/datadog-api-client-ruby/pull/4110)
* Add AI Gateway route permissions and safe editing [#4106](https://github.com/DataDog/datadog-api-client-ruby/pull/4106)
* Add Update Custom Costs file endpoint [#4104](https://github.com/DataDog/datadog-api-client-ruby/pull/4104)
* Add Agent Health issues list and get endpoints [#4103](https://github.com/DataDog/datadog-api-client-ruby/pull/4103)
* Document extra_tags in the AI Guard evaluate response [#4100](https://github.com/DataDog/datadog-api-client-ruby/pull/4100)
* Document anomaly_detection and end_to_end_acknowledgements in Observability Pipelines config [#4097](https://github.com/DataDog/datadog-api-client-ruby/pull/4097)
* Generate pup commands for security findings triage endpoints [#4096](https://github.com/DataDog/datadog-api-client-ruby/pull/4096)
* Add GitHub Action Connection support [#4095](https://github.com/DataDog/datadog-api-client-ruby/pull/4095)
* Publish usage quota lookup and include_descendants access control [#4094](https://github.com/DataDog/datadog-api-client-ruby/pull/4094)
* Add aastra job status and job duration fields to data-jobs monitor queries [#4092](https://github.com/DataDog/datadog-api-client-ruby/pull/4092)
* Point metrics API docs to the bulk list endpoint and fix parameter docs [#4091](https://github.com/DataDog/datadog-api-client-ruby/pull/4091)
* Align status page attributes with API responses [#4086](https://github.com/DataDog/datadog-api-client-ruby/pull/4086)
* Add preview Custom OIDC provider and persona mapping APIs [#4085](https://github.com/DataDog/datadog-api-client-ruby/pull/4085)
* Status Pages - Private pages API spec [#4084](https://github.com/DataDog/datadog-api-client-ruby/pull/4084)
* Publish Managed Archives API documentation [#4083](https://github.com/DataDog/datadog-api-client-ruby/pull/4083)
* Add AWS Secrets Manager support to Action Platform connections [#4082](https://github.com/DataDog/datadog-api-client-ruby/pull/4082)
* Add buffer options to Observability Pipelines datadog_metrics destination [#4080](https://github.com/DataDog/datadog-api-client-ruby/pull/4080)
* Add Bits AI Security Analyst investigations endpoints [#4079](https://github.com/DataDog/datadog-api-client-ruby/pull/4079)
* Add Heatgrid label formatting to dashboard OpenAPI spec [#4074](https://github.com/DataDog/datadog-api-client-ruby/pull/4074)
* Document Gateway provider permissions and saved restricted selections [#4070](https://github.com/DataDog/datadog-api-client-ruby/pull/4070)
* Make the AI Gateway configuration API public in Preview [#4069](https://github.com/DataDog/datadog-api-client-ruby/pull/4069)
* Add metric formula and function variable type for monitors [#4066](https://github.com/DataDog/datadog-api-client-ruby/pull/4066)
* Add rule_options to Monitor Notification Rule [#4063](https://github.com/DataDog/datadog-api-client-ruby/pull/4063)
* Add ai_provider to Custom Costs files [#4062](https://github.com/DataDog/datadog-api-client-ruby/pull/4062)
* Add customizable_content to On-Call Slack routing rule action [#4054](https://github.com/DataDog/datadog-api-client-ruby/pull/4054)
* Add AWS cloud authentication intake mapping endpoints [#4053](https://github.com/DataDog/datadog-api-client-ruby/pull/4053)
* Add resource_type_tag_filters to AWS metrics config [#4052](https://github.com/DataDog/datadog-api-client-ruby/pull/4052)
* Add Feature Flags change history list and CSV export endpoints [#4046](https://github.com/DataDog/datadog-api-client-ruby/pull/4046)
* Clarify monthly usage attribution month restriction [#4045](https://github.com/DataDog/datadog-api-client-ruby/pull/4045)
* Make rule version history endpoints GA [#4042](https://github.com/DataDog/datadog-api-client-ruby/pull/4042)
* Add Slack support to Execution Policy API [#4039](https://github.com/DataDog/datadog-api-client-ruby/pull/4039)
* Add Cloud SIEM rule proposal endpoints as unstable [#4036](https://github.com/DataDog/datadog-api-client-ruby/pull/4036)
* Add monitor notification rules write permission definition [#4033](https://github.com/DataDog/datadog-api-client-ruby/pull/4033)
* Add Custom Topology Map Widget [#4032](https://github.com/DataDog/datadog-api-client-ruby/pull/4032)
* Add visualization_layout to status page attributes [#4031](https://github.com/DataDog/datadog-api-client-ruby/pull/4031)
* Add recovery deadline and deletion slots to data deletion requests [#4029](https://github.com/DataDog/datadog-api-client-ruby/pull/4029)
* Add tag indexing rule exemption update endpoint [#4028](https://github.com/DataDog/datadog-api-client-ruby/pull/4028)
* Add Journey Paths widget definition [#4027](https://github.com/DataDog/datadog-api-client-ruby/pull/4027)
* Add POST /api/v2/on-call/pages/page_id/reroute endpoint [#4023](https://github.com/DataDog/datadog-api-client-ruby/pull/4023)
* Add rss_enabled to status page attributes [#4020](https://github.com/DataDog/datadog-api-client-ruby/pull/4020)
* Document AI Guard evaluation API [#4019](https://github.com/DataDog/datadog-api-client-ruby/pull/4019)
* Add users and role assignments includes to ListIncidentResponders [#4017](https://github.com/DataDog/datadog-api-client-ruby/pull/4017)
* Document tags field on update feature flag endpoint [#4014](https://github.com/DataDog/datadog-api-client-ruby/pull/4014)
* Publish temporary AI-credit grant request APIs in preview [#4013](https://github.com/DataDog/datadog-api-client-ruby/pull/4013)
* Add failure reason to historical job responses [#4012](https://github.com/DataDog/datadog-api-client-ruby/pull/4012)
* Add tag indexing rule exemptions list endpoint [#4011](https://github.com/DataDog/datadog-api-client-ruby/pull/4011)
* Add List, Cancel and Rehydrate Archive Search endpoints to the public API [#4010](https://github.com/DataDog/datadog-api-client-ruby/pull/4010)
* Add create_default_retention_filters to RUM application creation and document its 201 response [#4006](https://github.com/DataDog/datadog-api-client-ruby/pull/4006)
* Document team count in Update a Role API responses [#4002](https://github.com/DataDog/datadog-api-client-ruby/pull/4002)
* Add on-call GET pages endpoints [#4000](https://github.com/DataDog/datadog-api-client-ruby/pull/4000)
* Add ingestion_mode to ADX destination [#3999](https://github.com/DataDog/datadog-api-client-ruby/pull/3999)
* Expose recommended Sensitive Data Scanner suppressions [#3998](https://github.com/DataDog/datadog-api-client-ruby/pull/3998)
* Add samples to the Get error tracking issue endpoint [#3993](https://github.com/DataDog/datadog-api-client-ruby/pull/3993)
* Update team hierarchy members endpoint to preview [#3987](https://github.com/DataDog/datadog-api-client-ruby/pull/3987)
* Add list escalation policies endpoint [#3986](https://github.com/DataDog/datadog-api-client-ruby/pull/3986)
* Add spike protection processor to Observability Pipelines [#3982](https://github.com/DataDog/datadog-api-client-ruby/pull/3982)
* Add collect_service_quotas to AWS metrics config [#3979](https://github.com/DataDog/datadog-api-client-ruby/pull/3979)
* Add missing Teams response fields and pagination metadata [#3973](https://github.com/DataDog/datadog-api-client-ruby/pull/3973)
* publish PATCH saved filter API [#3966](https://github.com/DataDog/datadog-api-client-ruby/pull/3966)
* Add ServiceNow to Teams sync and team connections [#3965](https://github.com/DataDog/datadog-api-client-ruby/pull/3965)
* Add missing Amazon OpenSearch destination fields [#3964](https://github.com/DataDog/datadog-api-client-ruby/pull/3964)
* document agent health host issues endpoint [#3963](https://github.com/DataDog/datadog-api-client-ruby/pull/3963)
* Add executable and identifying_tags to process summary attributes [#3962](https://github.com/DataDog/datadog-api-client-ruby/pull/3962)
* Add Integration Accounts v2 API for Temporal Cloud OpenMetrics [#3961](https://github.com/DataDog/datadog-api-client-ruby/pull/3961)
* Promote usage quota pending limits to public unstable [#3955](https://github.com/DataDog/datadog-api-client-ruby/pull/3955)
* Publish derived metrics API documentation [#3954](https://github.com/DataDog/datadog-api-client-ruby/pull/3954)
* Add Cloud SIEM batch migration endpoints as unstable [#3950](https://github.com/DataDog/datadog-api-client-ruby/pull/3950)
* Scope Scorecards Outcomes Test And Document Pagination [#3948](https://github.com/DataDog/datadog-api-client-ruby/pull/3948)
* Document ListLLMObsPatternsTemplates endpoint [#3947](https://github.com/DataDog/datadog-api-client-ruby/pull/3947)
* Add team hierarchy members endpoint [#3946](https://github.com/DataDog/datadog-api-client-ruby/pull/3946)
* Add impact fields to tag indexing rule exemptions [#3945](https://github.com/DataDog/datadog-api-client-ruby/pull/3945)
* publish GetSavedFilter [#3944](https://github.com/DataDog/datadog-api-client-ruby/pull/3944)
* Add experiment protocol lifecycle operations [#3938](https://github.com/DataDog/datadog-api-client-ruby/pull/3938)
* Allow network device flows in dashboard formula queries [#3937](https://github.com/DataDog/datadog-api-client-ruby/pull/3937)
* Add Feature Flag list filters and pagination details [#3936](https://github.com/DataDog/datadog-api-client-ruby/pull/3936)
* Add generated metric aggregation option to Observability Pipelines [#3930](https://github.com/DataDog/datadog-api-client-ruby/pull/3930)
* Document debug ID lookup for JavaScript source maps [#3929](https://github.com/DataDog/datadog-api-client-ruby/pull/3929)
* Add azure_data_explorer destination to Observability Pipelines spec [#3924](https://github.com/DataDog/datadog-api-client-ruby/pull/3924)
* Add SQL rule fields to security monitoring rule queries [#3915](https://github.com/DataDog/datadog-api-client-ruby/pull/3915)
* Add on-call endpoints for overrides to the spec [#3909](https://github.com/DataDog/datadog-api-client-ruby/pull/3909)
* Add Org Groups endpoints to add and remove org group memberships [#3907](https://github.com/DataDog/datadog-api-client-ruby/pull/3907)

### Changed
* Make RUM Teams Ownership endpoints stable and opt into pup [#4262](https://github.com/DataDog/datadog-api-client-ruby/pull/4262)
* Clarify that Fleet Automation deployment file_path is relative to the Agent config directory [#4243](https://github.com/DataDog/datadog-api-client-ruby/pull/4243)
* Document missing AI Gateway control plane fields [#4241](https://github.com/DataDog/datadog-api-client-ruby/pull/4241)
* Document all-environment deployment gate API contract [#4233](https://github.com/DataDog/datadog-api-client-ruby/pull/4233)
* Improve Synthetics Code Execution discovery and search documentation  [#4220](https://github.com/DataDog/datadog-api-client-ruby/pull/4220)
* Declare historical metrics config write scope and release historical metrics endpoints [#4209](https://github.com/DataDog/datadog-api-client-ruby/pull/4209)
* Document external annotation attribution [#4167](https://github.com/DataDog/datadog-api-client-ruby/pull/4167)
* Document classified tier rules for AI Gateway routing rules [#4149](https://github.com/DataDog/datadog-api-client-ruby/pull/4149)
* Expose monthly resource usage in the public API [#4128](https://github.com/DataDog/datadog-api-client-ruby/pull/4128)
* Document estimate error responses and tag configuration 404 messages [#4120](https://github.com/DataDog/datadog-api-client-ruby/pull/4120)
* Document the metric name filter length limit on the list metrics endpoint [#4112](https://github.com/DataDog/datadog-api-client-ruby/pull/4112)
* Document tag indexing rule limits [#4093](https://github.com/DataDog/datadog-api-client-ruby/pull/4093)
* Document environment privacy settings and update behavior [#4087](https://github.com/DataDog/datadog-api-client-ruby/pull/4087)
* Remove preview notes from tag indexing rules endpoints [#4059](https://github.com/DataDog/datadog-api-client-ruby/pull/4059)
* Document empty meta in Sensitive Data Scanner responses [#4038](https://github.com/DataDog/datadog-api-client-ruby/pull/4038)
* Move CSM Ownership endpoints to /api/v2/security/ownership [#4037](https://github.com/DataDog/datadog-api-client-ruby/pull/4037)
* Rename Case Management notebook models [#4016](https://github.com/DataDog/datadog-api-client-ruby/pull/4016)
* Default logs archive compression to ZSTD [#3996](https://github.com/DataDog/datadog-api-client-ruby/pull/3996)
* Correct parameter limits and metric types for Get a list of metrics [#3988](https://github.com/DataDog/datadog-api-client-ruby/pull/3988)
* Add traces pipeline type to Observability Pipelines [#3974](https://github.com/DataDog/datadog-api-client-ruby/pull/3974)
* Rename DORA Metrics API section to Delivery Performance [#3931](https://github.com/DataDog/datadog-api-client-ruby/pull/3931)

### Deprecated
* Deprecate legacy Workload Protection agent rule read endpoints [#4238](https://github.com/DataDog/datadog-api-client-ruby/pull/4238)
* Deprecate np_rule_id on work item views [#4184](https://github.com/DataDog/datadog-api-client-ruby/pull/4184)
* Deprecate v1 key management endpoints [#4171](https://github.com/DataDog/datadog-api-client-ruby/pull/4171)
* Deprecate `service` in data-streams Topology Map widgets [#4141](https://github.com/DataDog/datadog-api-client-ruby/pull/4141)
* Move metric bulk-tags endpoints sunset date to 2026-11-01 [#4043](https://github.com/DataDog/datadog-api-client-ruby/pull/4043)
* Deprecate V1 Post an event and drop the V2 category caveat [#3992](https://github.com/DataDog/datadog-api-client-ruby/pull/3992)
* Add deprecation notice for estimated usage types in Usage Metering API endpoints [#3977](https://github.com/DataDog/datadog-api-client-ruby/pull/3977)

### Removed
* Remove key and description from Feature Flags environment responses [#4175](https://github.com/DataDog/datadog-api-client-ruby/pull/4175)
* Make legacy Workload Protection agent rule write operations private [#4135](https://github.com/DataDog/datadog-api-client-ruby/pull/4135)
* Remove deprecated control_id from GovernanceControlDetectionAttributes [#4111](https://github.com/DataDog/datadog-api-client-ruby/pull/4111)
* Make legacy Workload Protection policy download private [#4089](https://github.com/DataDog/datadog-api-client-ruby/pull/4089)
* Remove deprecated metric bulk-tags endpoints from public docs and SDKs [#4051](https://github.com/DataDog/datadog-api-client-ruby/pull/4051)
* Convert the legacy SPA endpoints to private operations [#3957](https://github.com/DataDog/datadog-api-client-ruby/pull/3957)
* Mark Network Health Insights API as private [#3912](https://github.com/DataDog/datadog-api-client-ruby/pull/3912)
* Remove Salesforce Incidents API spec, tests, and private endpoints [#3815](https://github.com/DataDog/datadog-api-client-ruby/pull/3815)

## 2.61.0/2026-10-13

### Added
* Clarify JavaScript source map listing and pagination [#3927](https://github.com/DataDog/datadog-api-client-ruby/pull/3927)
* Document public Deployment Gate and rule evaluation endpoints [#3926](https://github.com/DataDog/datadog-api-client-ruby/pull/3926)
* Add Heatgrid dashboard widget support [#3923](https://github.com/DataDog/datadog-api-client-ruby/pull/3923)
* Mark Bits Investigation endpoints as stable [#3922](https://github.com/DataDog/datadog-api-client-ruby/pull/3922)
* Add endpoint to override the severity of security findings [#3919](https://github.com/DataDog/datadog-api-client-ruby/pull/3919)
* Include the matched shard in the SPA v2 response [#3918](https://github.com/DataDog/datadog-api-client-ruby/pull/3918)
* Add reroute_to_team action to On-Call team routing rules [#3917](https://github.com/DataDog/datadog-api-client-ruby/pull/3917)
* Add aggregate event-time configuration to Observability Pipelines [#3911](https://github.com/DataDog/datadog-api-client-ruby/pull/3911)
* Publish Cloud Cost Management cloud account listing [#3910](https://github.com/DataDog/datadog-api-client-ruby/pull/3910)
* Add AI Impact user activity endpoint [#3902](https://github.com/DataDog/datadog-api-client-ruby/pull/3902)
* Rename Patch a deployment event to Mark a deployment as failed by ID [#3901](https://github.com/DataDog/datadog-api-client-ruby/pull/3901)
* Promote Mark a deployment as failed by version endpoint to GA [#3900](https://github.com/DataDog/datadog-api-client-ruby/pull/3900)
* Document Supply Chain Firewall reports API [#3899](https://github.com/DataDog/datadog-api-client-ruby/pull/3899)
* Add compatibleVersion to security monitoring rule responses [#3897](https://github.com/DataDog/datadog-api-client-ruby/pull/3897)
* Add CI job logs intake API [#3895](https://github.com/DataDog/datadog-api-client-ruby/pull/3895)
* Add Archive Search endpoints to the public API [#3893](https://github.com/DataDog/datadog-api-client-ruby/pull/3893)
* Add SPA recommendations v2 endpoint [#3891](https://github.com/DataDog/datadog-api-client-ruby/pull/3891)
* Add dashboard experience type to API responses [#3890](https://github.com/DataDog/datadog-api-client-ruby/pull/3890)
* Extend Cloud Auth Config endpoints to support new GitHub provider [#3889](https://github.com/DataDog/datadog-api-client-ruby/pull/3889)
* Add case_stream to dashboard list stream sources [#3884](https://github.com/DataDog/datadog-api-client-ruby/pull/3884)
* Add metrics enrichment table processor to Observability Pipelines [#3883](https://github.com/DataDog/datadog-api-client-ruby/pull/3883)
* Add bits_ai_auto_investigate to synthetics test options [#3880](https://github.com/DataDog/datadog-api-client-ruby/pull/3880)
* Document `source` field in DataDeletionResponseItemAttributes [#3879](https://github.com/DataDog/datadog-api-client-ruby/pull/3879)
* Document Flink as a Confluent Cloud resource type [#3875](https://github.com/DataDog/datadog-api-client-ruby/pull/3875)
* Document recently updated entities endpoint and entity_type parameter [#3874](https://github.com/DataDog/datadog-api-client-ruby/pull/3874)
* Publish stable Experiments v2 APIs [#3871](https://github.com/DataDog/datadog-api-client-ruby/pull/3871)
* Document leak information on personal and service access tokens [#3868](https://github.com/DataDog/datadog-api-client-ruby/pull/3868)
* Increase Reference Tables Upsert/DeleteRows payload limit to 1 MiB [#3858](https://github.com/DataDog/datadog-api-client-ruby/pull/3858)
* add recipient_email and servicenow to team notification rule [#3855](https://github.com/DataDog/datadog-api-client-ruby/pull/3855)
* Document the meta object returned by Reference Tables Get rows by id [#3837](https://github.com/DataDog/datadog-api-client-ruby/pull/3837)
* Add support for general investigations to Bits Investigations trigger API [#3830](https://github.com/DataDog/datadog-api-client-ruby/pull/3830)
* Document managed prompt message placeholders [#3805](https://github.com/DataDog/datadog-api-client-ruby/pull/3805)

### Changed
* Document AI Impact user activity endpoint under DORA Metrics [#3921](https://github.com/DataDog/datadog-api-client-ruby/pull/3921)
* Document dashboard quality scores in usage APIs [#3908](https://github.com/DataDog/datadog-api-client-ruby/pull/3908)
* Update signalsDetected description to reflect risk-contributing signals [#3824](https://github.com/DataDog/datadog-api-client-ruby/pull/3824)

### Fixed
* Allow null default_value in governance control parameter definitions [#3920](https://github.com/DataDog/datadog-api-client-ruby/pull/3920)
* Remove bearer token auth from the CreateEvent intake endpoint [#3916](https://github.com/DataDog/datadog-api-client-ruby/pull/3916)
* Clarify the Archive Search tag description [#3903](https://github.com/DataDog/datadog-api-client-ruby/pull/3903)
* Fix Workload Protection policy creation success response to 201 Created [#3896](https://github.com/DataDog/datadog-api-client-ruby/pull/3896)
* Document DDSQL query permissions and OAuth scope [#3873](https://github.com/DataDog/datadog-api-client-ruby/pull/3873)
* Specify UUID format for Databricks Private Action Runner connection fields [#3860](https://github.com/DataDog/datadog-api-client-ruby/pull/3860)
* CCM Recommendations API - Re-add filter request attribute and fix sort examples [#3843](https://github.com/DataDog/datadog-api-client-ruby/pull/3843)
* Automation pipelines require ID in updates and use different request/response schemas [#3778](https://github.com/DataDog/datadog-api-client-ruby/pull/3778)
* RUM Rename feature to journey strong link to link in comments and desc [#3747](https://github.com/DataDog/datadog-api-client-ruby/pull/3747)
* Document missing limitations and 409 response for org disable endpoint [#3601](https://github.com/DataDog/datadog-api-client-ruby/pull/3601)

### Deprecated
* Deprecate Salesforce Incidents API endpoints [#3913](https://github.com/DataDog/datadog-api-client-ruby/pull/3913)

### Removed
* Retire the RUM aggregated signals and problems endpoint [#3876](https://github.com/DataDog/datadog-api-client-ruby/pull/3876)

## 2.60.0/2026-09-24

### Added
* Document Deployment Gate evaluation APIs [#3846](https://github.com/DataDog/datadog-api-client-ruby/pull/3846)
* Update GCP V2 API spec to support is_org_folder_resource_collection_enabled  [#3839](https://github.com/DataDog/datadog-api-client-ruby/pull/3839)
* allow billing read for ListQuotas GET endpoint [#3831](https://github.com/DataDog/datadog-api-client-ruby/pull/3831)
* Document run_as attribute and with_run_as param for downtime v2 API [#3825](https://github.com/DataDog/datadog-api-client-ruby/pull/3825)
* Add draft monitor permissions definition [#3819](https://github.com/DataDog/datadog-api-client-ruby/pull/3819)
* Add sensitivePrivileges field to Workflow Automation spec [#3818](https://github.com/DataDog/datadog-api-client-ruby/pull/3818)
* Document NDM device tag sources [#3811](https://github.com/DataDog/datadog-api-client-ruby/pull/3811)
* Document GetBudget response metadata [#3808](https://github.com/DataDog/datadog-api-client-ruby/pull/3808)
* LLMObs Document version-pinned prompt composition [#3804](https://github.com/DataDog/datadog-api-client-ruby/pull/3804)
* Add versioned prompt configuration [#3803](https://github.com/DataDog/datadog-api-client-ruby/pull/3803)
* Document OAuth v2 OIDC discovery endpoint [#3802](https://github.com/DataDog/datadog-api-client-ruby/pull/3802)
* Add prometheus remote write source and sink to obs-pipelines public api spec [#3798](https://github.com/DataDog/datadog-api-client-ruby/pull/3798)
* Allow up to three timeseries anomaly investigation results [#3797](https://github.com/DataDog/datadog-api-client-ruby/pull/3797)
* Security findings default and regular inbox rules API spec [#3795](https://github.com/DataDog/datadog-api-client-ruby/pull/3795)
* Add Integration Accounts v2 API for Snowflake [#3794](https://github.com/DataDog/datadog-api-client-ruby/pull/3794)
* Add downtime duration policy to Monitor Config Policy API spec [#3792](https://github.com/DataDog/datadog-api-client-ruby/pull/3792)
* Add overflow and metrics destinations, deprecate generate_datadog_metrics, add custom auth for http_client [#3791](https://github.com/DataDog/datadog-api-client-ruby/pull/3791)
* promote GET `/api/v2/on-call/schedules` to a public ListOnCallSchedules operation [#3790](https://github.com/DataDog/datadog-api-client-ruby/pull/3790)
* Add documentation for name filter query parameter in ListStatusPages [#3789](https://github.com/DataDog/datadog-api-client-ruby/pull/3789)
* Add embedded app widgets to the Dashboard API [#3785](https://github.com/DataDog/datadog-api-client-ruby/pull/3785)
* Support frontend annotation display blocks [#3784](https://github.com/DataDog/datadog-api-client-ruby/pull/3784)
* Accept the linear ticket creation target in security pipelines automation [#3783](https://github.com/DataDog/datadog-api-client-ruby/pull/3783)
* Add timeseries anomaly investigations API [#3775](https://github.com/DataDog/datadog-api-client-ruby/pull/3775)
* Add monitor IDs to deployment rules [#3773](https://github.com/DataDog/datadog-api-client-ruby/pull/3773)
* Change usage quotas public APIs to only required billing_edit [#3771](https://github.com/DataDog/datadog-api-client-ruby/pull/3771)
* Add `sensitive_data` and `serverless_function_code_vulnerability` to security finding notification API spec [#3770](https://github.com/DataDog/datadog-api-client-ruby/pull/3770)
* Add Integration Accounts v2 API for Databricks [#3765](https://github.com/DataDog/datadog-api-client-ruby/pull/3765)
* Add unit cost ROI endpoints to Cloud Cost Management [#3760](https://github.com/DataDog/datadog-api-client-ruby/pull/3760)
* Add annotated interaction details endpoint [#3753](https://github.com/DataDog/datadog-api-client-ruby/pull/3753)
* [DEM-68] - Publish DEM Journey APIs [#3751](https://github.com/DataDog/datadog-api-client-ruby/pull/3751)
* Document NDM device tag sources [#3712](https://github.com/DataDog/datadog-api-client-ruby/pull/3712)
* Promote Code Coverage v2 endpoints to stable [#3684](https://github.com/DataDog/datadog-api-client-ruby/pull/3684)
* Document include_scopes query param on GET /api/v2/permissions [#3649](https://github.com/DataDog/datadog-api-client-ruby/pull/3649)

### Removed
* Remove deprecated queried_tags_window_seconds and related_asset_tags fields [#3842](https://github.com/DataDog/datadog-api-client-ruby/pull/3842)
* Deprecate POST incidents /cases/page endpoint [#3832](https://github.com/DataDog/datadog-api-client-ruby/pull/3832)
* Remove actor_handle and actor_type from the CSM ownership feedback request [#3767](https://github.com/DataDog/datadog-api-client-ruby/pull/3767)

### Fixed
* Fix static analysis OpenAPI drift [#3841](https://github.com/DataDog/datadog-api-client-ruby/pull/3841)
* Allow SDS configuration metadata extensions [#3838](https://github.com/DataDog/datadog-api-client-ruby/pull/3838)
* Fix cost recommendations JSON API request schema [#3826](https://github.com/DataDog/datadog-api-client-ruby/pull/3826)
* Add Private Action Runner flag to API key schemas [#3823](https://github.com/DataDog/datadog-api-client-ruby/pull/3823)
* Document monitor scope for investigations [#3799](https://github.com/DataDog/datadog-api-client-ruby/pull/3799)
* Fix static-analysis-api spec drift [#3787](https://github.com/DataDog/datadog-api-client-ruby/pull/3787)
* Release 2.59.1 without generated test assets [#3766](https://github.com/DataDog/datadog-api-client-ruby/pull/3766)

### Changed
* Normalize Twilio and Elastic Cloud integration account specs [#3816](https://github.com/DataDog/datadog-api-client-ruby/pull/3816)
* Use JSONAPI error schema for cost tag endpoints [#3813](https://github.com/DataDog/datadog-api-client-ruby/pull/3813)
* Fix GetBudget costs_unit.id type to integer [#3810](https://github.com/DataDog/datadog-api-client-ruby/pull/3810)

### Deprecated
* Deprecate OCI config listing endpoint [#3744](https://github.com/DataDog/datadog-api-client-ruby/pull/3744)

## 2.59.1/2026-09-03

### Fixed
* Exclude generated test assets from the published gem

## 2.59.0/2026-09-02

### Added
* Add opentelemetry metrics destination to observability pipelines public api spec [#3737](https://github.com/DataDog/datadog-api-client-ruby/pull/3737)
* Add incident and Slack reaction triggers to Workflow Automation [#3736](https://github.com/DataDog/datadog-api-client-ruby/pull/3736)
* Publish unstable STIX ingestion API [#3735](https://github.com/DataDog/datadog-api-client-ruby/pull/3735)
* [AGV-1596] Add is_iac support to send X-Datadog-Managed-By header [#3726](https://github.com/DataDog/datadog-api-client-ruby/pull/3726)
* Add warmup, fail_on_no_groups_found, and fail_on_no_data to Deployment Gates monitor rule options [#3725](https://github.com/DataDog/datadog-api-client-ruby/pull/3725)
* Add server.response.body.raw WAF address [#3713](https://github.com/DataDog/datadog-api-client-ruby/pull/3713)
* Fix estimate endpoint query params to match live schema [#3708](https://github.com/DataDog/datadog-api-client-ruby/pull/3708)
* Add zstd/compression to archive destinations [#3706](https://github.com/DataDog/datadog-api-client-ruby/pull/3706)
* Sync LLM Obs annotation access docs [#3701](https://github.com/DataDog/datadog-api-client-ruby/pull/3701)
* RUM - Make exclusion filter operations public [#3699](https://github.com/DataDog/datadog-api-client-ruby/pull/3699)
* Add OpenAPI docs for usage quotas admin [#3698](https://github.com/DataDog/datadog-api-client-ruby/pull/3698)
* API spec for severity modifiers automation pipelines [#3689](https://github.com/DataDog/datadog-api-client-ruby/pull/3689)
* Add bundle_config to Monitor Notification Rule [#3688](https://github.com/DataDog/datadog-api-client-ruby/pull/3688)
* Document RUM retention quota config API [#3687](https://github.com/DataDog/datadog-api-client-ruby/pull/3687)
* Add Integration Accounts v2 API for Twilio and Elastic Cloud [#3683](https://github.com/DataDog/datadog-api-client-ruby/pull/3683)
* Add endpoint_target field to Splunk HEC destination [#3682](https://github.com/DataDog/datadog-api-client-ruby/pull/3682)
* Add public Execution Policies endpoints [#3679](https://github.com/DataDog/datadog-api-client-ruby/pull/3679)
* Add OpenAPI spec for RUM Teams Ownership public API [#3674](https://github.com/DataDog/datadog-api-client-ruby/pull/3674)
* Add tags to Action Connection API spec [#3673](https://github.com/DataDog/datadog-api-client-ruby/pull/3673)
* Add Work Management note to Case Management API tag description [#3671](https://github.com/DataDog/datadog-api-client-ruby/pull/3671)
* Add OAuth support for v2 Logs queries [#3670](https://github.com/DataDog/datadog-api-client-ruby/pull/3670)
* Declare OAuth support for Events Search [#3668](https://github.com/DataDog/datadog-api-client-ruby/pull/3668)
* Add is_deleted query parameter to ListSLOs [#3640](https://github.com/DataDog/datadog-api-client-ruby/pull/3640)

### Changed
* Promote usage quotas admin endpoints to public unstable [#3731](https://github.com/DataDog/datadog-api-client-ruby/pull/3731)
* AI Gateway - Fully type private beta control plane API [#3721](https://github.com/DataDog/datadog-api-client-ruby/pull/3721)
* Fix SCA OpenAPI drift [#3718](https://github.com/DataDog/datadog-api-client-ruby/pull/3718)
* Mark Data Deletion API as GA and update documentation [#3704](https://github.com/DataDog/datadog-api-client-ruby/pull/3704)
* Update CODEOWNERS to IDP pack [#3686](https://github.com/DataDog/datadog-api-client-ruby/pull/3686)
* Remove status_pages_settings_write as an accepted permission from Status Pages publishing APIs [#3681](https://github.com/DataDog/datadog-api-client-ruby/pull/3681)
* Rename Tag Policies to Tag Rules and move to /api/v2/governance/tag_rules [#3654](https://github.com/DataDog/datadog-api-client-ruby/pull/3654)

### Fixed
* Fix CreateTeamConnections example missing required type fields [#3720](https://github.com/DataDog/datadog-api-client-ruby/pull/3720)
* Fix ARM API security spec drift [#3711](https://github.com/DataDog/datadog-api-client-ruby/pull/3711)

### Removed
* Rename spec to RUM Retention Quotas and remove unsupported mode [#3707](https://github.com/DataDog/datadog-api-client-ruby/pull/3707)
* Make LLM Observability data deletion endpoint private [#3678](https://github.com/DataDog/datadog-api-client-ruby/pull/3678)

### Deprecated
* Mark unused AWS logs v1 endpoints as deprecated [#3505](https://github.com/DataDog/datadog-api-client-ruby/pull/3505)

## 2.58.0/2026-08-12

### Changed
* 200 col lim explicit in api docs [#3667](https://github.com/DataDog/datadog-api-client-ruby/pull/3667)
* Add GET/PATCH /api/v2/ci/github/accounts to CI Visibility spec [#3656](https://github.com/DataDog/datadog-api-client-ruby/pull/3656)
* Mark supported_values as nullable and remove unused detection_frequency in Governance Console API [#3653](https://github.com/DataDog/datadog-api-client-ruby/pull/3653)

### Added
* Add llm-observability alert monitor type [#3666](https://github.com/DataDog/datadog-api-client-ruby/pull/3666)
* Add allowed_resources to Deployment Gates FDD rule options [#3665](https://github.com/DataDog/datadog-api-client-ruby/pull/3665)
* Document meta.idempotency_key in CreateDegradation and UpdateDegradation [#3659](https://github.com/DataDog/datadog-api-client-ruby/pull/3659)
*  Add spec for maintenance update edit endpoint [#3650](https://github.com/DataDog/datadog-api-client-ruby/pull/3650)
* Document PATCH /api/v2/dora/deployments [#3646](https://github.com/DataDog/datadog-api-client-ruby/pull/3646)

### Removed
* Update Status Pages UpdateStatusPage documentation to reflect enabled attribute deprecation [#3663](https://github.com/DataDog/datadog-api-client-ruby/pull/3663)
* Make RUM rate limit config API private pending rename [#3657](https://github.com/DataDog/datadog-api-client-ruby/pull/3657)

### Fixed
* Remove redundant otel fields from Fleet Automation v2 agent detail endpoint [#3655](https://github.com/DataDog/datadog-api-client-ruby/pull/3655)

## 2.57.0/2026-08-06

### Fixed
* Fleet Automation v2 remove deprecated or redundant agent detail fields [#3643](https://github.com/DataDog/datadog-api-client-ruby/pull/3643)
* Uppercase automation rule trigger and action type enum values [#3637](https://github.com/DataDog/datadog-api-client-ruby/pull/3637)
* Fix broken JSON API shape for security monitoring rules bulk delete [#3612](https://github.com/DataDog/datadog-api-client-ruby/pull/3612)
* Document CNM API authorization requirements [#3609](https://github.com/DataDog/datadog-api-client-ruby/pull/3609)
* Fix incident user-defined role policy not required on create [#3596](https://github.com/DataDog/datadog-api-client-ruby/pull/3596)
* Document 409 and 412 error codes for UpsertRows/DeleteRows [#3578](https://github.com/DataDog/datadog-api-client-ruby/pull/3578)
* Add `template_variables` to Notebooks v1 API spec [#3547](https://github.com/DataDog/datadog-api-client-ruby/pull/3547)

### Added
* data quality monitor sensitivity definition [#3639](https://github.com/DataDog/datadog-api-client-ruby/pull/3639)
* Add SSE-KMS encryption fields to ObservabilityPipelineAmazonS3Destination for datadog_archives [#3628](https://github.com/DataDog/datadog-api-client-ruby/pull/3628)
* Adds documentation for historical metrics endpoints [#3626](https://github.com/DataDog/datadog-api-client-ruby/pull/3626)
* Remove unit conversion notes from usage metering descriptions [#3621](https://github.com/DataDog/datadog-api-client-ruby/pull/3621)
* Add impact_score and impact_level to Flaky Test Management API spec [#3617](https://github.com/DataDog/datadog-api-client-ruby/pull/3617)
* Add list custom LLM Obs evaluator configs endpoint [#3615](https://github.com/DataDog/datadog-api-client-ruby/pull/3615)
* Promote RUM Operations endpoints from private to public [#3608](https://github.com/DataDog/datadog-api-client-ruby/pull/3608)
* Add TLS support and server_name SNI option to Observability Pipelines client components [#3607](https://github.com/DataDog/datadog-api-client-ruby/pull/3607)
* Add workflow schedule overlap behavior [#3606](https://github.com/DataDog/datadog-api-client-ruby/pull/3606)
* Add notice templates to the Status Pages API spec [#3605](https://github.com/DataDog/datadog-api-client-ruby/pull/3605)
* Add `key-value` type in Logs Array processor [#3604](https://github.com/DataDog/datadog-api-client-ruby/pull/3604)
* Expand incidents postmortem-templates spec to full CRUD contract [#3598](https://github.com/DataDog/datadog-api-client-ruby/pull/3598)
* Remove unstable tags from Case Management APIs [#3597](https://github.com/DataDog/datadog-api-client-ruby/pull/3597)
* Add CSM Ownership settings endpoints [#3594](https://github.com/DataDog/datadog-api-client-ruby/pull/3594)
* Add DD_ENV filter to Feature Flags environments API [#3593](https://github.com/DataDog/datadog-api-client-ruby/pull/3593)
* Add Exclude-mode tag usage fields to tag indexing rules [#3587](https://github.com/DataDog/datadog-api-client-ruby/pull/3587)
* Add feature-flag type to restriction policies [#3586](https://github.com/DataDog/datadog-api-client-ruby/pull/3586)
* Add public API spec for LLM Observability prompt registry CRUD endpoints [#3584](https://github.com/DataDog/datadog-api-client-ruby/pull/3584)
* Add public DDSQL tabular query endpoints [#3583](https://github.com/DataDog/datadog-api-client-ruby/pull/3583)
* Add function and cloud_function fields to Azure and GCP scan options [#3581](https://github.com/DataDog/datadog-api-client-ruby/pull/3581)
* Add WAF custom rule file addresses [#3580](https://github.com/DataDog/datadog-api-client-ruby/pull/3580)
* Make incident user-defined-roles API public but keep it unstable [#3577](https://github.com/DataDog/datadog-api-client-ruby/pull/3577)
* Add OpenAPI spec for GET /api/v2/org_group_policy_suggestions [#3576](https://github.com/DataDog/datadog-api-client-ruby/pull/3576)
* Add cloud-agnostic account filters endpoints to Cloud Cost Management [#3575](https://github.com/DataDog/datadog-api-client-ruby/pull/3575)
* Add GET endpoint for custom forecast [#3570](https://github.com/DataDog/datadog-api-client-ruby/pull/3570)
* Add OpenAPI specs for ListDatasetReportSchedules and PrintReport [#3568](https://github.com/DataDog/datadog-api-client-ruby/pull/3568)
* Add editable field to critical assets attributes [#3567](https://github.com/DataDog/datadog-api-client-ruby/pull/3567)
* Add GET /api/v2/on-call/schedules/schedule_id/responders spec [#3566](https://github.com/DataDog/datadog-api-client-ruby/pull/3566)
* Add OpenAPI spec for hostmap widgwet DDSQL request shape, deprecate legacy metric shape [#3558](https://github.com/DataDog/datadog-api-client-ruby/pull/3558)
* Document secmon-public-api Entra ID integration endpoints [#3556](https://github.com/DataDog/datadog-api-client-ruby/pull/3556)
* Add AWS integration metric name filters and preview endpoints [#3552](https://github.com/DataDog/datadog-api-client-ruby/pull/3552)
* Add public unstable spec for Security Findings Linear endpoints [#3546](https://github.com/DataDog/datadog-api-client-ruby/pull/3546)
* Add workload activity rule type to notification rules [#3544](https://github.com/DataDog/datadog-api-client-ruby/pull/3544)
* Add configuration attribute to incident type schema [#3543](https://github.com/DataDog/datadog-api-client-ruby/pull/3543)
* Add OpenAPI spec for POST /api/v2/snapshot [#3542](https://github.com/DataDog/datadog-api-client-ruby/pull/3542)
* Add SSE-KMS encryption fields to ObservabilityPipelineAmazonS3GenericDestination [#3541](https://github.com/DataDog/datadog-api-client-ruby/pull/3541)
* Add included rows to batchrowsquery and pagination meta to listrows for reference tables responses [#3538](https://github.com/DataDog/datadog-api-client-ruby/pull/3538)
* security-monitoring - add description field to critical assets API spec [#3537](https://github.com/DataDog/datadog-api-client-ruby/pull/3537)
* Mark ServiceNow triage endpoints as stable [#3535](https://github.com/DataDog/datadog-api-client-ruby/pull/3535)
* Add Obs Pipeline Grok processor updates to OpenAPI Spec [#3533](https://github.com/DataDog/datadog-api-client-ruby/pull/3533)
* Add OpenAPI spec `version` attribute for Logs Transactions V2 Preview [#3532](https://github.com/DataDog/datadog-api-client-ruby/pull/3532)
* Page related updates to synthetics  [#3531](https://github.com/DataDog/datadog-api-client-ruby/pull/3531)
* Add public v2 OpenAPI operations for governance console [#3523](https://github.com/DataDog/datadog-api-client-ruby/pull/3523)
* Add UK1 [#3518](https://github.com/DataDog/datadog-api-client-ruby/pull/3518)
* Add OpenAPI spec for identity providers and Authorized client apis [#3479](https://github.com/DataDog/datadog-api-client-ruby/pull/3479)
* Add DashboardDefaultTimeframe schema and default_timeframe to Dashboard [#3439](https://github.com/DataDog/datadog-api-client-ruby/pull/3439)
* Add OpenAPI spec for api v2 rum config [#3437](https://github.com/DataDog/datadog-api-client-ruby/pull/3437)
* Add OpenAPI specifications for incidents-rapid-api endpoints [#3413](https://github.com/DataDog/datadog-api-client-ruby/pull/3413)

### Changed
* Fleet Automation promote ready v2 endpoints to public [#3632](https://github.com/DataDog/datadog-api-client-ruby/pull/3632)
* Migrate tag-policies routes to snake_case [#3616](https://github.com/DataDog/datadog-api-client-ruby/pull/3616)
* Deprecate report-related endpoints from SLO documentation [#3613](https://github.com/DataDog/datadog-api-client-ruby/pull/3613)
* Update documentation according to new content pack states endpoint response shape [#3595](https://github.com/DataDog/datadog-api-client-ruby/pull/3595)
* Mark Linear security findings endpoints as stable [#3589](https://github.com/DataDog/datadog-api-client-ruby/pull/3589)
* Mark custom forecast endpoints as generally available [#3588](https://github.com/DataDog/datadog-api-client-ruby/pull/3588)
* Change TopologyMapWidgetDefinition to oneOf with TopologyMapServiceMapDefinitionServiceMap [#3559](https://github.com/DataDog/datadog-api-client-ruby/pull/3559)
* Update ListAssetsSBOMs spec - require asset_type on first page, add ServerlessFunction asset type [#3549](https://github.com/DataDog/datadog-api-client-ruby/pull/3549)
* Fix DORA deployment and incident read responses to use date-time timestamps [#3548](https://github.com/DataDog/datadog-api-client-ruby/pull/3548)
* Allow using access key to specify AWS s3 integration in create / update logs archives [#3486](https://github.com/DataDog/datadog-api-client-ruby/pull/3486)
* Add saved filters endpoints to the Feature Flags API [#3467](https://github.com/DataDog/datadog-api-client-ruby/pull/3467)

### Removed
* Remove prerequisite, table_id, and attached_to fields from incident user-defined field API [#3554](https://github.com/DataDog/datadog-api-client-ruby/pull/3554)

## 2.56.0/2026-06-30

### Added
* Add the uk1 data center. [#3530](https://github.com/DataDog/datadog-api-client-ruby/pull/3530)
* [obs-pipelines] Add TLS support to cloud_prem destination [#3525](https://github.com/DataDog/datadog-api-client-ruby/pull/3525)
* Add OpenAPI spec for k9-integration-api security findings and vulnerabilities [#3522](https://github.com/DataDog/datadog-api-client-ruby/pull/3522)
* Document metrics volume includes [#3520](https://github.com/DataDog/datadog-api-client-ruby/pull/3520)
* Add buffer configuration to ClickHouse destination [#3519](https://github.com/DataDog/datadog-api-client-ruby/pull/3519)
* Add public API endpoints for feature flag variant create, update, and delete [#3517](https://github.com/DataDog/datadog-api-client-ruby/pull/3517)
* Add public v2 OpenAPI operations for governance controls [#3515](https://github.com/DataDog/datadog-api-client-ruby/pull/3515)
* Add ObservabilityPipelineClickhouseDestination to OpenAPI spec [#3514](https://github.com/DataDog/datadog-api-client-ruby/pull/3514)
* Add ObservabilityPipelineWebsocketSource to schema [#3512](https://github.com/DataDog/datadog-api-client-ruby/pull/3512)
* Add security_filters and rules resource types to terraform export endpoints [#3510](https://github.com/DataDog/datadog-api-client-ruby/pull/3510)
* Add OpenAPI for Cloud Cost Management custom forecast endpoints [#3509](https://github.com/DataDog/datadog-api-client-ruby/pull/3509)
* Add Edit and Delete Notice Update and Slack icon support in API spec [#3504](https://github.com/DataDog/datadog-api-client-ruby/pull/3504)
* Add OpenAPI spec for RUM Remote Config endpoints [#3499](https://github.com/DataDog/datadog-api-client-ruby/pull/3499)
* Add OpenAPI spec for code-coverage PR summary and files endpoints [#3498](https://github.com/DataDog/datadog-api-client-ruby/pull/3498)
* feat(test-optimization): update service settings API with override and inherit fields [#3497](https://github.com/DataDog/datadog-api-client-ruby/pull/3497)
* Add public API for security findings automation rules [#3495](https://github.com/DataDog/datadog-api-client-ruby/pull/3495)
* Add OpenAPI spec for governance insights [#3490](https://github.com/DataDog/datadog-api-client-ruby/pull/3490)
* Add OpenAPI specs for reporting schedule endpoints [#3484](https://github.com/DataDog/datadog-api-client-ruby/pull/3484)
* Add LogsArrayMapProcessor to OpenAPI v1 spec [#3458](https://github.com/DataDog/datadog-api-client-ruby/pull/3458)
* Update GetBudget API spec with cost query parameters and custom forecast fields [#3457](https://github.com/DataDog/datadog-api-client-ruby/pull/3457)

### Changed
* Update worked_by param to accept handle instead of UUID [#3529](https://github.com/DataDog/datadog-api-client-ruby/pull/3529)
* Add support for running CI jobs [#3516](https://github.com/DataDog/datadog-api-client-ruby/pull/3516)
* Mark tag indexing rule endpoints as Preview in API spec [#3496](https://github.com/DataDog/datadog-api-client-ruby/pull/3496)

### Deprecated
* Remove Compliance Findings rule-based view endpoint from OpenAPI v2 [#3526](https://github.com/DataDog/datadog-api-client-ruby/pull/3526)

### Fixed
* Fix test by adding on_missing_data options to the req payload [#3524](https://github.com/DataDog/datadog-api-client-ruby/pull/3524)

## 2.55.0/2026-06-17

### Added
* Add captureNetworkPayloads for Synthetics Browser tests [#3494](https://github.com/DataDog/datadog-api-client-ruby/pull/3494)
* Set x-keep-typed-in-additional-properties on UsageSummary schemas [#3493](https://github.com/DataDog/datadog-api-client-ruby/pull/3493)
* add OpenAPI spec for Tag Policies API [#3489](https://github.com/DataDog/datadog-api-client-ruby/pull/3489)
* Mark ServiceNow triage endpoints as stable [#3487](https://github.com/DataDog/datadog-api-client-ruby/pull/3487)
* Add restore rule version endpoint in detection rules [#3480](https://github.com/DataDog/datadog-api-client-ruby/pull/3480)
* Document LLM Observability Patterns API [#3478](https://github.com/DataDog/datadog-api-client-ruby/pull/3478)
* Add OpenAPI spec for max session duration endpoint [#3476](https://github.com/DataDog/datadog-api-client-ruby/pull/3476)
* Additional Forms v2 API endpoints [#3475](https://github.com/DataDog/datadog-api-client-ruby/pull/3475)
* Add observability pipelines Generate metrics processor [#3472](https://github.com/DataDog/datadog-api-client-ruby/pull/3472)
* Add GET /api/v2/integration/slack/user-bindings to Slack integration spec [#3470](https://github.com/DataDog/datadog-api-client-ruby/pull/3470)
* Add OpenAPI spec for CSM settings endpoints [#3469](https://github.com/DataDog/datadog-api-client-ruby/pull/3469)
* Add OpenAPI spec for CSM ownership-api endpoints [#3468](https://github.com/DataDog/datadog-api-client-ruby/pull/3468)
* Add configuration field to deployment gates evaluation API [#3464](https://github.com/DataDog/datadog-api-client-ruby/pull/3464)
* Add triage endpoint and fields to IoC Explorer API docs [#3463](https://github.com/DataDog/datadog-api-client-ruby/pull/3463)
* Add GetSingleEntityContext endpoint to security monitoring spec [#3461](https://github.com/DataDog/datadog-api-client-ruby/pull/3461)
* Add int64 format and extract inline schemas [#3460](https://github.com/DataDog/datadog-api-client-ruby/pull/3460)
* Add metric filter query parameter to Cloud Cost Management tag metadata tag sources endpoint [#3459](https://github.com/DataDog/datadog-api-client-ruby/pull/3459)
* Document SendSecurityMonitoringNotificationPreview endpoint [#3456](https://github.com/DataDog/datadog-api-client-ruby/pull/3456)
* Add filter[owned_by] parameter to GET /api/v2/application_keys [#3455](https://github.com/DataDog/datadog-api-client-ruby/pull/3455)
* Add OpenAPI spec for App Builder Forms v2 API  [#3453](https://github.com/DataDog/datadog-api-client-ruby/pull/3453)
* Add JWT authentication type for Synthetics HTTP API tests [#3452](https://github.com/DataDog/datadog-api-client-ruby/pull/3452)
* Add shared dashboard list OpenAPI spec [#3449](https://github.com/DataDog/datadog-api-client-ruby/pull/3449)
* Expose usage summary keys for June SKUs [#3448](https://github.com/DataDog/datadog-api-client-ruby/pull/3448)
* Add slo_query to SLO Correction API for global correction support [#3447](https://github.com/DataDog/datadog-api-client-ruby/pull/3447)
* Add OpenAPI spec for SAML configuration endpoints [#3446](https://github.com/DataDog/datadog-api-client-ruby/pull/3446)
* Add OpenAPI spec for /api/v2/network-health-insights [#3444](https://github.com/DataDog/datadog-api-client-ruby/pull/3444)
* [error-tracking] Add Linear issue to API endpoints response schemas [#3443](https://github.com/DataDog/datadog-api-client-ruby/pull/3443)
* Add OpenAPI spec for ASM services v2 endpoint [#3442](https://github.com/DataDog/datadog-api-client-ruby/pull/3442)
* Add OpenAPI spec for stegadography get-widgets endpoint [#3438](https://github.com/DataDog/datadog-api-client-ruby/pull/3438)
* Add OpenAPI spec for OAuth2 well-known sites endpoint [#3436](https://github.com/DataDog/datadog-api-client-ruby/pull/3436)
* Add available_fields endpoint to usage summary [#3435](https://github.com/DataDog/datadog-api-client-ruby/pull/3435)
* add issue_stream to public spec  [#3433](https://github.com/DataDog/datadog-api-client-ruby/pull/3433)
* Add public OpenAPI spec for report schedule create and update [#3432](https://github.com/DataDog/datadog-api-client-ruby/pull/3432)
* Add ListWorkflows endpoint to Workflow Automation [#3431](https://github.com/DataDog/datadog-api-client-ruby/pull/3431)
* Add edited_before and viewed_before filters to ListDashboardsUsage [#3427](https://github.com/DataDog/datadog-api-client-ruby/pull/3427)
* Add tag indexing rule APIs to v2 metrics spec [#3426](https://github.com/DataDog/datadog-api-client-ruby/pull/3426)
* Add OpenAPI spec for global orgs endpoint [#3424](https://github.com/DataDog/datadog-api-client-ruby/pull/3424)
* doc ml obs Expose LLM Observability annotation endpoints [#3423](https://github.com/DataDog/datadog-api-client-ruby/pull/3423)
* Add OpenAPI spec for sourcemap-admin public endpoints [#3421](https://github.com/DataDog/datadog-api-client-ruby/pull/3421)
* RUM - Add OpenAPI spec for hardcoded retention filters [#3420](https://github.com/DataDog/datadog-api-client-ruby/pull/3420)
* Add missing query parameter to CNM aggregated connections and DNS endpoints [#3419](https://github.com/DataDog/datadog-api-client-ruby/pull/3419)
* Add RUM rate limit configuration v2 endpoints [#3418](https://github.com/DataDog/datadog-api-client-ruby/pull/3418)
* Update ListVolumesByMetricName description for Metric Name Pricing [#3417](https://github.com/DataDog/datadog-api-client-ruby/pull/3417)
* Add status-page resource to restriction policy API docs [#3415](https://github.com/DataDog/datadog-api-client-ruby/pull/3415)
* Add public OpenAPI ops for Salesforce-incidents orgs and templates [#3414](https://github.com/DataDog/datadog-api-client-ruby/pull/3414)
* Add partitioning_attributes and lookup_attributes to Log Archives spec [#3412](https://github.com/DataDog/datadog-api-client-ruby/pull/3412)
* Add OpenAPI spec for security monitoring bulk convert rules endpoint [#3411](https://github.com/DataDog/datadog-api-client-ruby/pull/3411)
* Add public OpenAPI ops for Webhooks OAuth2 client credentials [#3410](https://github.com/DataDog/datadog-api-client-ruby/pull/3410)
* Add public OpenAPI ops for Statuspage account and URL settings [#3409](https://github.com/DataDog/datadog-api-client-ruby/pull/3409)
* Add new Host Map widget infrastructure request type [#3408](https://github.com/DataDog/datadog-api-client-ruby/pull/3408)
* Add public OpenAPI ops for Opsgenie accounts CRUD [#3407](https://github.com/DataDog/datadog-api-client-ruby/pull/3407)
*  Allow llm-observability data source in formula event queries [#3405](https://github.com/DataDog/datadog-api-client-ruby/pull/3405)
* Add OpenAPI spec for APM spans-public-api trace endpoints [#3403](https://github.com/DataDog/datadog-api-client-ruby/pull/3403)
* Add DeleteSyncConfig OpenAPI endpoint for Storage Management [#3401](https://github.com/DataDog/datadog-api-client-ruby/pull/3401)
* Add OpenAPI spec for OAuth2 client endpoints [#3400](https://github.com/DataDog/datadog-api-client-ruby/pull/3400)
* Add OpenAPI specs for SCA licenses and dependency scan endpoints [#3399](https://github.com/DataDog/datadog-api-client-ruby/pull/3399)
* Allow apm metrics data source for distribution histogram request [#3395](https://github.com/DataDog/datadog-api-client-ruby/pull/3395)
* Add is_backfilled to our Status Pages degradations and maintenances API responses.  [#3391](https://github.com/DataDog/datadog-api-client-ruby/pull/3391)
* Add OpenAPI for LLM Observability dataset export batch_update clone restore and records upload SSE [#3389](https://github.com/DataDog/datadog-api-client-ruby/pull/3389)
* Add OpenAPI specs for secmon-public-api datasets endpoints [#3387](https://github.com/DataDog/datadog-api-client-ruby/pull/3387)
* Add OpenAPI specs for static-analysis-api missing endpoints [#3385](https://github.com/DataDog/datadog-api-client-ruby/pull/3385)
* RUM - add API endpoints for permanent retention filters [#3384](https://github.com/DataDog/datadog-api-client-ruby/pull/3384)
* Add siem_12mo_retention and siem_6mo_retention to usage API [#3381](https://github.com/DataDog/datadog-api-client-ruby/pull/3381)
* Add serverless_apps_dsm_fargate_tasks fields to usage metering API [#3380](https://github.com/DataDog/datadog-api-client-ruby/pull/3380)
* Add Cloud Cost Management tag_metadata months endpoint [#3379](https://github.com/DataDog/datadog-api-client-ruby/pull/3379)
* Add observability pipelines splunk HEC metrics destination [#3378](https://github.com/DataDog/datadog-api-client-ruby/pull/3378)
* Add comparison to QueryValueWidgetRequest for surfacing the change indicator feature  [#3377](https://github.com/DataDog/datadog-api-client-ruby/pull/3377)
* Support for In-App WAF policies operations [#3376](https://github.com/DataDog/datadog-api-client-ruby/pull/3376)
* Add OpenAPI for LLM Observability dataset draft state and versions [#3374](https://github.com/DataDog/datadog-api-client-ruby/pull/3374)
* Document LLM Observability org config endpoints [#3372](https://github.com/DataDog/datadog-api-client-ruby/pull/3372)
* Add OpenAPI spec for IDP entity integration configs [#3371](https://github.com/DataDog/datadog-api-client-ruby/pull/3371)
* Add OpenAPI specs for app-builder blueprints, tags, and private query endpoints [#3370](https://github.com/DataDog/datadog-api-client-ruby/pull/3370)
* Add buffer support to remaining Observability Pipelines destinations [#3369](https://github.com/DataDog/datadog-api-client-ruby/pull/3369)
* Add critical_query / critical_recovery_query to MonitorThresholds [#3368](https://github.com/DataDog/datadog-api-client-ruby/pull/3368)
* Sync 'status_pages.yaml' files with backend [#3367](https://github.com/DataDog/datadog-api-client-ruby/pull/3367)
* Add OpenAPI spec for v2 customer org disable endpoint [#3366](https://github.com/DataDog/datadog-api-client-ruby/pull/3366)
* Add Annotations API v2 spec [#3365](https://github.com/DataDog/datadog-api-client-ruby/pull/3365)
* Document LLM Observability LLM provider integration endpoints [#3363](https://github.com/DataDog/datadog-api-client-ruby/pull/3363)
* Add ValidateAWSCCMConfig operation to AWS integration v2 spec [#3362](https://github.com/DataDog/datadog-api-client-ruby/pull/3362)
* Add baselineUserLocationsDuration to Impossible Travel rule options [#3361](https://github.com/DataDog/datadog-api-client-ruby/pull/3361)
* Add OpenAPI spec for RUM insight aggregation endpoints [#3359](https://github.com/DataDog/datadog-api-client-ruby/pull/3359)
* Add OpenAPI definitions for path-param tag_description endpoints [#3358](https://github.com/DataDog/datadog-api-client-ruby/pull/3358)
* Monitors Augmented Query Add Group By Source [#3357](https://github.com/DataDog/datadog-api-client-ruby/pull/3357)
* Add mcp step subtype to synthetics multi-step api tests [#3356](https://github.com/DataDog/datadog-api-client-ruby/pull/3356)
* Document Cloud SIEM Growth and Content owned endpoints [#3354](https://github.com/DataDog/datadog-api-client-ruby/pull/3354)
* Add API fields for jobs_monitoring_orchestrators [#3352](https://github.com/DataDog/datadog-api-client-ruby/pull/3352)
* Add OpenAPI specs for 36 undocumented case-rapid-api v2 endpoints [#3351](https://github.com/DataDog/datadog-api-client-ruby/pull/3351)
* Document LLM Observability Experiments search endpoints [#3350](https://github.com/DataDog/datadog-api-client-ruby/pull/3350)
* Add new metrics processors in Observability Pipelines [#3348](https://github.com/DataDog/datadog-api-client-ruby/pull/3348)
* Add OpenAPI spec for Model Lab API v2 endpoints [#3347](https://github.com/DataDog/datadog-api-client-ruby/pull/3347)
* Update observability pipelines databricks_zerobus destination endpoint fields to be secret [#3346](https://github.com/DataDog/datadog-api-client-ruby/pull/3346)
* Add csm_host_pro hosts agentless scanners to usage metering API [#3345](https://github.com/DataDog/datadog-api-client-ruby/pull/3345)
* Add Dashboards Usage v2 endpoints [#3344](https://github.com/DataDog/datadog-api-client-ruby/pull/3344)
* observability pipelines add tls.verify_certificate field to multiple push sources [#3343](https://github.com/DataDog/datadog-api-client-ruby/pull/3343)
* Update Synthetics downtime spec: gate write ops on default-settings and add monthly weekday positions [#3342](https://github.com/DataDog/datadog-api-client-ruby/pull/3342)
* Add TCP congestion signals to CNM aggregated connections spec [#3341](https://github.com/DataDog/datadog-api-client-ruby/pull/3341)
* Add ListReferenceTableRows endpoint to Reference Tables [#3339](https://github.com/DataDog/datadog-api-client-ruby/pull/3339)
* Cloud Cost Recommendations Search API [#3334](https://github.com/DataDog/datadog-api-client-ruby/pull/3334)
* Add Cloud Cost Management tag_metadata endpoints [#3333](https://github.com/DataDog/datadog-api-client-ruby/pull/3333)
* feat - Add data-jobs alert monitor type support [#3330](https://github.com/DataDog/datadog-api-client-ruby/pull/3330)
* Add display_block interaction type to LLM Obs annotation queues [#3328](https://github.com/DataDog/datadog-api-client-ruby/pull/3328)
* Add exclude-attribute processor to logs pipelines [#3316](https://github.com/DataDog/datadog-api-client-ruby/pull/3316)
* Add missing scorecards OpenAPI specs [#3315](https://github.com/DataDog/datadog-api-client-ruby/pull/3315)
* Adding valid tokens to Splunk and HTTP server source [#3311](https://github.com/DataDog/datadog-api-client-ruby/pull/3311)
* Add escalation policy routing action with support hours and acknowledgment timeout to On-Call routing rules [#3294](https://github.com/DataDog/datadog-api-client-ruby/pull/3294)
* Add created_at/modified_at to LLM Obs annotation queue interaction responses [#3244](https://github.com/DataDog/datadog-api-client-ruby/pull/3244)

### Removed
* Remove deprecated incident services APIs (/api/v2/services) [#3483](https://github.com/DataDog/datadog-api-client-ruby/pull/3483)
* Make fleet-automation clusters and instrumented_pods specs private [#3473](https://github.com/DataDog/datadog-api-client-ruby/pull/3473)

### Changed
* Add DELETE user-binding endpoint to Microsoft Teams Integration spec [#3477](https://github.com/DataDog/datadog-api-client-ruby/pull/3477)
* Add Google Chat organizations, delegated-user, and target-audience OpenAPI operations [#3454](https://github.com/DataDog/datadog-api-client-ruby/pull/3454)
* Update param spec for GET experiments in LLM Observability [#3429](https://github.com/DataDog/datadog-api-client-ruby/pull/3429)
* Add risk-scores entityID spec [#3422](https://github.com/DataDog/datadog-api-client-ruby/pull/3422)
* Update PAT and SAT api spec [#3404](https://github.com/DataDog/datadog-api-client-ruby/pull/3404)
* Rename Tiers for Org Group Policies and Remove Include Memberships Support [#3373](https://github.com/DataDog/datadog-api-client-ruby/pull/3373)
* Document LLM Observability span search and data deletion endpoints [#3360](https://github.com/DataDog/datadog-api-client-ruby/pull/3360)

### Deprecated
* Deprecate bulk tag config API endpoints [#3471](https://github.com/DataDog/datadog-api-client-ruby/pull/3471)
* Move MuteFindings operation to private spec [#3462](https://github.com/DataDog/datadog-api-client-ruby/pull/3462)

### Fixed
* Fix RUM casing in descriptions and summaries [#3434](https://github.com/DataDog/datadog-api-client-ruby/pull/3434)
* Reconcile SIEM historical detections OpenAPI with current schema [#3390](https://github.com/DataDog/datadog-api-client-ruby/pull/3390)
* security-monitoring - Change histsignals/search method from GET to POST [#3386](https://github.com/DataDog/datadog-api-client-ruby/pull/3386)

### Security
* [CRED-2625] Redact Authorization (Bearer) header in sanitize_request_header [#3340](https://github.com/DataDog/datadog-api-client-ruby/pull/3340)

## 2.54.0/2026-05-15

### Added
* Add Compliance Findings rule-based view endpoint to OpenAPI v2 [#3329](https://github.com/DataDog/datadog-api-client-ruby/pull/3329)
* Add window[seconds] query parameter for look back [#3327](https://github.com/DataDog/datadog-api-client-ruby/pull/3327)
* Add OpenAPI spec for cost-planning-api commitment program endpoints [#3324](https://github.com/DataDog/datadog-api-client-ruby/pull/3324)
* Add regression fields to Error Tracking API responses [#3323](https://github.com/DataDog/datadog-api-client-ruby/pull/3323)
* Add OpenAPI for Cloud Cost Management anomalies endpoints [#3320](https://github.com/DataDog/datadog-api-client-ruby/pull/3320)
* Allow errors data source in formula event queries for dashboards [#3314](https://github.com/DataDog/datadog-api-client-ruby/pull/3314)
* Document Cloud Cost Management v2 tags and tag_keys endpoints [#3313](https://github.com/DataDog/datadog-api-client-ruby/pull/3313)
* Add OpenAPI definition for CCM ListCostTagDescriptions [#3310](https://github.com/DataDog/datadog-api-client-ruby/pull/3310)
* Add OpenAPI spec for current user endpoints [#3306](https://github.com/DataDog/datadog-api-client-ruby/pull/3306)
* Add state filter for Search Error Tracking Issues API [#3300](https://github.com/DataDog/datadog-api-client-ruby/pull/3300)
* Add OpenAPI spec for email transport webhook intake [#3299](https://github.com/DataDog/datadog-api-client-ruby/pull/3299)
* Add integration_type for Microsoft Teams to IncidentIntegrationMetadataAttributes [#3298](https://github.com/DataDog/datadog-api-client-ruby/pull/3298)
* Add cross_org_uuids to v2 query endpoints [#3296](https://github.com/DataDog/datadog-api-client-ruby/pull/3296)
* Add GKE Autopilot usage types to API documentation [#3291](https://github.com/DataDog/datadog-api-client-ruby/pull/3291)
* Add session interaction type to LLM Observability API spec [#3290](https://github.com/DataDog/datadog-api-client-ruby/pull/3290)
* Add OpenAPI spec for authn-validation /api/v2/validate endpoint [#3289](https://github.com/DataDog/datadog-api-client-ruby/pull/3289)
* Add OpenAPI definitions for CCM status endpoints [#3288](https://github.com/DataDog/datadog-api-client-ruby/pull/3288)
* Add style and sort to TreeMapWidgetRequest and sort to SunburstWidgetRequest for Dashboards [#3278](https://github.com/DataDog/datadog-api-client-ruby/pull/3278)
* Add `compression_method` field to Log Archives [#3277](https://github.com/DataDog/datadog-api-client-ruby/pull/3277)
* Cloud inventory api sync config endpoint documentation [#3276](https://github.com/DataDog/datadog-api-client-ruby/pull/3276)
* Add Point Plot widget to dashboard API spec [#3274](https://github.com/DataDog/datadog-api-client-ruby/pull/3274)
* Add backfilled degradation and maintenance endpoints to Status Pages [#3273](https://github.com/DataDog/datadog-api-client-ruby/pull/3273)
* Add Cloud Cost Management ListCostOCIConfigs endpoint [#3272](https://github.com/DataDog/datadog-api-client-ruby/pull/3272)
* Add Observability pipelines databricks_zerobus destination [#3266](https://github.com/DataDog/datadog-api-client-ruby/pull/3266)
* Add infra_storage_mgmt_objects_count_avg fields to usage summary API [#3265](https://github.com/DataDog/datadog-api-client-ruby/pull/3265)
* RUM - Add Source Map Intake API endpoint specification [#3264](https://github.com/DataDog/datadog-api-client-ruby/pull/3264)
* Document bulk delete security monitoring rules endpoint [#3260](https://github.com/DataDog/datadog-api-client-ruby/pull/3260)
* Add compliance_host to Agentless Scanning scan options [#3259](https://github.com/DataDog/datadog-api-client-ruby/pull/3259)
* Add MuteSecurityFindings endpoint spec [#3253](https://github.com/DataDog/datadog-api-client-ruby/pull/3253)
* Add OpenAPI documentation for Synthetics downtime endpoints [#3252](https://github.com/DataDog/datadog-api-client-ruby/pull/3252)
* Add feature_flags_config_requests to usage summary API [#3225](https://github.com/DataDog/datadog-api-client-ruby/pull/3225)
* Add specs for ListOrgsV2 and DeleteUserInvitations [#3206](https://github.com/DataDog/datadog-api-client-ruby/pull/3206)
* Add infra_host_basic and eph_infra_host_basic to usage metering API [#3178](https://github.com/DataDog/datadog-api-client-ruby/pull/3178)

### Changed
* Mark email transport webhook endpoint as private [#3318](https://github.com/DataDog/datadog-api-client-ruby/pull/3318)
* Mark Test Optimization endpoints as stable [#3270](https://github.com/DataDog/datadog-api-client-ruby/pull/3270)
* Document Annotations label schema API for AI Observability [#3268](https://github.com/DataDog/datadog-api-client-ruby/pull/3268)
* Security Monitoring - expand learningDuration and forgetAfter to support up to 30 days [#3231](https://github.com/DataDog/datadog-api-client-ruby/pull/3231)

### Removed
* Remove deprecated incident teams endpoints [#3304](https://github.com/DataDog/datadog-api-client-ruby/pull/3304)
* Remove deprecated allocation key fields from feature flags API [#3247](https://github.com/DataDog/datadog-api-client-ruby/pull/3247)

### Fixed
* Widgets API - add complete create/update example for cloud_cost_summary [#3286](https://github.com/DataDog/datadog-api-client-ruby/pull/3286)
* Fix Org Groups pagination response shape (meta.page + links) [#3279](https://github.com/DataDog/datadog-api-client-ruby/pull/3279)
* Clarify metrics API query strings [#3269](https://github.com/DataDog/datadog-api-client-ruby/pull/3269)

### Deprecated
* Update Status Pages API documentation to reflect deprecation of creating a published status page [#3256](https://github.com/DataDog/datadog-api-client-ruby/pull/3256)

## 2.53.0/2026-04-24

### Changed
* Add GET OrgGroupPolicy and OrgGroupPolicyOverride, Add policy_type/enforcement_tier fields, Remove enforced_at field [#3255](https://github.com/DataDog/datadog-api-client-ruby/pull/3255)
* Rename pat_uuid to pat_id and remove alias field from PAT spec [#3251](https://github.com/DataDog/datadog-api-client-ruby/pull/3251)
* Add GET OrgGroupPolicy and OrgGroupPolicyOverride, Add policy_type/enforcement_tier fields, Remove enforced_at field [#3237](https://github.com/DataDog/datadog-api-client-ruby/pull/3237)
* Rename pat_uuid to pat_id and remove alias field from PAT spec [#3234](https://github.com/DataDog/datadog-api-client-ruby/pull/3234)
* Security Monitoring - Revert rename of historical job API endpoints to threat hunting [#3221](https://github.com/DataDog/datadog-api-client-ruby/pull/3221)
* Update SearchFlakyTests endpoint documentation [#3196](https://github.com/DataDog/datadog-api-client-ruby/pull/3196)

### Removed
* Remove unsupported operators from CCM Custom Allocation Rules feature [#3249](https://github.com/DataDog/datadog-api-client-ruby/pull/3249)

### Added
* Add us2.ddog-gov.com. [#3246](https://github.com/DataDog/datadog-api-client-ruby/pull/3246)
* Add OpenAPI spec for v2 Synthetics test result endpoints [#3242](https://github.com/DataDog/datadog-api-client-ruby/pull/3242)
* Document signals triage update endpoints [#3240](https://github.com/DataDog/datadog-api-client-ruby/pull/3240)
* Security notifications - Add SAST and secret rule types [#3235](https://github.com/DataDog/datadog-api-client-ruby/pull/3235)
* Add OpenAPI documentation for list and get indicators of compromise endpoints [#3232](https://github.com/DataDog/datadog-api-client-ruby/pull/3232)
* Cloud SIEM - Document content packs SIEM endpoints [#3230](https://github.com/DataDog/datadog-api-client-ruby/pull/3230)
* Add domain prefix filter query parameter to list status pages API [#3226](https://github.com/DataDog/datadog-api-client-ruby/pull/3226)
* Add OpenAPI documentation for LLM Observability eval config CRUD endpoints [#3224](https://github.com/DataDog/datadog-api-client-ruby/pull/3224)
* Add OpenAPI spec for Bits AI SRE investigations [#3220](https://github.com/DataDog/datadog-api-client-ruby/pull/3220)
* Add API spec for security monitoring terraform export endpoints [#3219](https://github.com/DataDog/datadog-api-client-ruby/pull/3219)
* Add team and assignee filters for Search Error Tracking Issues API [#3218](https://github.com/DataDog/datadog-api-client-ruby/pull/3218)
* Add missing params to ListCustomCostsFiles [#3216](https://github.com/DataDog/datadog-api-client-ruby/pull/3216)
* Add Product Analytics widget definitions [#3215](https://github.com/DataDog/datadog-api-client-ruby/pull/3215)
* Add OpenAPI spec for Dashboard Secure Embed endpoints [#3214](https://github.com/DataDog/datadog-api-client-ruby/pull/3214)
* Add fleet tracers, clusters, and instrumented pods endpoints [#3213](https://github.com/DataDog/datadog-api-client-ruby/pull/3213)
* Adding all Observability Pipeline new hec_token related features into the api [#3212](https://github.com/DataDog/datadog-api-client-ruby/pull/3212)
* Add public POST/PATCH endpoints for Flaky Tests Management policies [#3211](https://github.com/DataDog/datadog-api-client-ruby/pull/3211)
* Add CCM spend usage type breakdown fields [#3210](https://github.com/DataDog/datadog-api-client-ruby/pull/3210)
* Adding compression optional field to Amazon S3 source [#3205](https://github.com/DataDog/datadog-api-client-ruby/pull/3205)
* Add Annotations endpoints [#3203](https://github.com/DataDog/datadog-api-client-ruby/pull/3203)
* Add Org Groups API specification [#3202](https://github.com/DataDog/datadog-api-client-ruby/pull/3202)
* Add unstable PUT /api/v2/anonymize_users endpoint [#3201](https://github.com/DataDog/datadog-api-client-ruby/pull/3201)
* Add Obs Pipelines Elasticsearch metrics destination and new fields [#3195](https://github.com/DataDog/datadog-api-client-ruby/pull/3195)
* Add OpenAPI spec for Bits AI SRE investigations [#3194](https://github.com/DataDog/datadog-api-client-ruby/pull/3194)
* Add PAT/SAT management API endpoints [#3192](https://github.com/DataDog/datadog-api-client-ruby/pull/3192)
* Add query type schemas for timeseries-query data sources [#3189](https://github.com/DataDog/datadog-api-client-ruby/pull/3189)
* Add OpenAPI documentation for signal investigation queries and suggested actions endpoints [#3188](https://github.com/DataDog/datadog-api-client-ruby/pull/3188)
* add api spec for feature flags allocations and exposure schedules endpoints [#3184](https://github.com/DataDog/datadog-api-client-ruby/pull/3184)
* Add Publish and Unpublish API documentation for Status Pages [#3182](https://github.com/DataDog/datadog-api-client-ruby/pull/3182)
* feat: add drag and drop as new synthetics browser step type  [#3179](https://github.com/DataDog/datadog-api-client-ruby/pull/3179)
* Allow monitor notification rule on restriction policy [#3175](https://github.com/DataDog/datadog-api-client-ruby/pull/3175)
* Add support for configuring Splunk sourcetype in Custom Destinations [#3164](https://github.com/DataDog/datadog-api-client-ruby/pull/3164)
* Add OpenAPI documentation for scorecards endpoints [#2984](https://github.com/DataDog/datadog-api-client-ruby/pull/2984)

### Fixed
* Add security_signals to SecurityMonitoringStandardDataSource [#3204](https://github.com/DataDog/datadog-api-client-ruby/pull/3204)

## 2.52.0/2026-04-01

### Added
* Add Synthetics test file upload and download endpoints [#3176](https://github.com/DataDog/datadog-api-client-ruby/pull/3176)
* document v2 stable mcnulty-web-py3 endpoints [#3174](https://github.com/DataDog/datadog-api-client-ruby/pull/3174)
* document synthetics API to retrieve fast test result [#3170](https://github.com/DataDog/datadog-api-client-ruby/pull/3170)
* Add description field to widget definition schemas [#3153](https://github.com/DataDog/datadog-api-client-ruby/pull/3153)
* Add Widgets API v2 OpenAPI spec [#3152](https://github.com/DataDog/datadog-api-client-ruby/pull/3152)
* Add bulk triage endpoints for security monitoring signals [#3151](https://github.com/DataDog/datadog-api-client-ruby/pull/3151)
* Add cost_aggregation parameter to GetEstimatedCostByOrg [#3146](https://github.com/DataDog/datadog-api-client-ruby/pull/3146)
* Add new endpoints for Test Optimization settings for service [#3141](https://github.com/DataDog/datadog-api-client-ruby/pull/3141)
* dashboards - Add DashboardTab schema and tabs property to Dashboard spec [#3139](https://github.com/DataDog/datadog-api-client-ruby/pull/3139)
* Add WildcardWidgetDefinition to Dashboard spec [#3136](https://github.com/DataDog/datadog-api-client-ruby/pull/3136)
* Add feature flags public api endpoints to api spec [#3132](https://github.com/DataDog/datadog-api-client-ruby/pull/3132)
* Use openapi-transformer split mechanism for full spec generation [#3131](https://github.com/DataDog/datadog-api-client-ruby/pull/3131)
* Add v2 deployment gates evaluation endpoints [#3130](https://github.com/DataDog/datadog-api-client-ruby/pull/3130)
* Make datadog agent source address configurable in Observability Pipelines [#3126](https://github.com/DataDog/datadog-api-client-ruby/pull/3126)
* Add OpenAPI documentation for keep_unmatched field in ocsf mapper processor  [#3122](https://github.com/DataDog/datadog-api-client-ruby/pull/3122)
* Add Batch Rows Query Endpoint to Reference Tables API spec [#3119](https://github.com/DataDog/datadog-api-client-ruby/pull/3119)
* Add apm_metrics query support to dashboard OpenAPI spec [#3116](https://github.com/DataDog/datadog-api-client-ruby/pull/3116)
* Add Observability Pipelines Amazon S3 Generic destination [#3111](https://github.com/DataDog/datadog-api-client-ruby/pull/3111)
* [OPA-4681] Update Public API for Splunk HEC destination indexed_fields [#3107](https://github.com/DataDog/datadog-api-client-ruby/pull/3107)
* RUM - simplify cross-product sampling descriptions on rum-retention-filters API docs [#3069](https://github.com/DataDog/datadog-api-client-ruby/pull/3069)
* Add `name_aliases` field to `PermissionAttributes` for `ListPermissions` endpoint [#3068](https://github.com/DataDog/datadog-api-client-ruby/pull/3068)
* Add audit track to list of available org connections [#3065](https://github.com/DataDog/datadog-api-client-ruby/pull/3065)
* Add partial hierarchy selection to team sync endpoints [#3060](https://github.com/DataDog/datadog-api-client-ruby/pull/3060)
* Add support for composite queries on monitor variables [#3057](https://github.com/DataDog/datadog-api-client-ruby/pull/3057)
* Adds OpenTelemetry source support for metrics pipelines [#3054](https://github.com/DataDog/datadog-api-client-ruby/pull/3054)
* Add Edge Devices Monitoring fields to usage summary API [#3050](https://github.com/DataDog/datadog-api-client-ruby/pull/3050)
* Add Network Path fields to usage summary API [#3048](https://github.com/DataDog/datadog-api-client-ruby/pull/3048)
* Add OCI support to Cloud Security Management Enterprise usage fields [#3037](https://github.com/DataDog/datadog-api-client-ruby/pull/3037)
* Add bad events support in metric SLOs [#3035](https://github.com/DataDog/datadog-api-client-ruby/pull/3035)
* dashboards - Add DashboardTab schema and tabs property to Dashboard spec [#3011](https://github.com/DataDog/datadog-api-client-ruby/pull/3011)
* Timeseries Request Style supports value labels field [#2983](https://github.com/DataDog/datadog-api-client-ruby/pull/2983)
* Add specs for new ccm_config endpoints [#2902](https://github.com/DataDog/datadog-api-client-ruby/pull/2902)
* Add Sankey widget definition to Dashboards api specs [#2880](https://github.com/DataDog/datadog-api-client-ruby/pull/2880)

### Fixed
* Fix consistency issues in security monitoring signal triage routes [#3167](https://github.com/DataDog/datadog-api-client-ruby/pull/3167)
* Add pageStart extension to case management pagination [#3157](https://github.com/DataDog/datadog-api-client-ruby/pull/3157)
* Fix consistency issues in security monitoring signal triage routes [#3150](https://github.com/DataDog/datadog-api-client-ruby/pull/3150)
* Allow cursor base pagination to query extra page until collection is empty in Ruby and Golang [#3062](https://github.com/DataDog/datadog-api-client-ruby/pull/3062)

### Deprecated
* Deprecate ListVulnerabilities endpoint [#3148](https://github.com/DataDog/datadog-api-client-ruby/pull/3148)
* Deprecate appsecspans datasource in SecurityMonitoringStandardDataSource [#3120](https://github.com/DataDog/datadog-api-client-ruby/pull/3120)

### Changed
* Add sample_attribute to log exclusion filter [#3145](https://github.com/DataDog/datadog-api-client-ruby/pull/3145)
* Add tags and description fields to the logs nested pipeline type LogsPipelineProcessor [#3134](https://github.com/DataDog/datadog-api-client-ruby/pull/3134)
* Update documentation for api/v2/metrics endpoint [#3125](https://github.com/DataDog/datadog-api-client-ruby/pull/3125)
* Use repository_id in DORA deployment GET docs [#3067](https://github.com/DataDog/datadog-api-client-ruby/pull/3067)
* Observability Pipelines - Updating descriptions and making the tags field optional not required [#3038](https://github.com/DataDog/datadog-api-client-ruby/pull/3038)
* Fix Restriction Policies API documentation - add missing resource types [#3001](https://github.com/DataDog/datadog-api-client-ruby/pull/3001)

## 2.51.0/2026-03-06

### Added
* Billing_plan field deprecation - correction start date [#3059](https://github.com/DataDog/datadog-api-client-ruby/pull/3059)
* Add ci_code_coverage_committers to usage API [#3056](https://github.com/DataDog/datadog-api-client-ruby/pull/3056)
* Expose usage-attribution-types publicly and update attribution descriptions [#3055](https://github.com/DataDog/datadog-api-client-ruby/pull/3055)
* Add new param to api/v2/metrics [#3049](https://github.com/DataDog/datadog-api-client-ruby/pull/3049)
* Add FormulaAndFunctionEventQueryGroupByFields schema to support flat group_by form [#3046](https://github.com/DataDog/datadog-api-client-ruby/pull/3046)
* billing_plan field deprecation in billable-summary endpoint [#3043](https://github.com/DataDog/datadog-api-client-ruby/pull/3043)
* Add OpenAPI spec for LLM Observability Experiments API [#3042](https://github.com/DataDog/datadog-api-client-ruby/pull/3042)
* Add missing persona_mapping endpoints [#3029](https://github.com/DataDog/datadog-api-client-ruby/pull/3029)
* Adding Observability Pipelines Secret Management feature support [#3027](https://github.com/DataDog/datadog-api-client-ruby/pull/3027)
* Workflow Automation - Add Form Trigger [#3026](https://github.com/DataDog/datadog-api-client-ruby/pull/3026)
* Add Maintenances and minor updates to Status Pages API [#3025](https://github.com/DataDog/datadog-api-client-ruby/pull/3025)
* Introduce api/v2/integration API endpoint [#3018](https://github.com/DataDog/datadog-api-client-ruby/pull/3018)
* Add OpenAPI spec for Change Management endpoints [#3016](https://github.com/DataDog/datadog-api-client-ruby/pull/3016)
* Add sort parameter to detection rules list endpoint [#3013](https://github.com/DataDog/datadog-api-client-ruby/pull/3013)
* Add public documentation on NDM interface tags endpoint [#3010](https://github.com/DataDog/datadog-api-client-ruby/pull/3010)
* Add documentation for POST api/v2/incidents/import [#3007](https://github.com/DataDog/datadog-api-client-ruby/pull/3007)
* Post an event v2 API - add a new enum value to links.category field and add pattern validation on changed_resource.name field [#3006](https://github.com/DataDog/datadog-api-client-ruby/pull/3006)
* Add receives_permissions_from field to Roles API [#3000](https://github.com/DataDog/datadog-api-client-ruby/pull/3000)
* Adding custom mapper support to Observability Pipelines OCSF Mapper [#2995](https://github.com/DataDog/datadog-api-client-ruby/pull/2995)
* Add seats API v2 endpoints with error responses and required fields [#2992](https://github.com/DataDog/datadog-api-client-ruby/pull/2992)
* Added support for Google Chat Organization Handles Public API [#2973](https://github.com/DataDog/datadog-api-client-ruby/pull/2973)
* Add Network Path test endpoints to v2 spec [#2966](https://github.com/DataDog/datadog-api-client-ruby/pull/2966)
* Add OpenAPI documentation for cloud-auth-config service [#2938](https://github.com/DataDog/datadog-api-client-ruby/pull/2938)
* Add suppression sort by create date [#2923](https://github.com/DataDog/datadog-api-client-ruby/pull/2923)

### Deprecated
* Mark legacy non-FnF query fields and WidgetEvent as deprecated in dashboard spec + update Distribuition docs [#3045](https://github.com/DataDog/datadog-api-client-ruby/pull/3045)

### Fixed
* Fix WidgetNewFixedSpan - timestamps are milliseconds not seconds [#3021](https://github.com/DataDog/datadog-api-client-ruby/pull/3021)
* Increase validation limit on integration type [#3014](https://github.com/DataDog/datadog-api-client-ruby/pull/3014)

## 2.50.0/2026-02-17

### Fixed
* Add mandatory filter env parameter to APM services endpoint [#3005](https://github.com/DataDog/datadog-api-client-ruby/pull/3005)
* Resolve issue where the go client cannot resolve between memoryBuffer and memoryBufferSize options [#3002](https://github.com/DataDog/datadog-api-client-ruby/pull/3002)
* [CWS-5817] Add workload_activity rule type to OpenAPI spec [#2960](https://github.com/DataDog/datadog-api-client-ruby/pull/2960)
* Modify api spec description of create postmortem attachment [#2959](https://github.com/DataDog/datadog-api-client-ruby/pull/2959)
* Update some SDS status codes [#2912](https://github.com/DataDog/datadog-api-client-ruby/pull/2912)
* Update api/v2/incidents/id/attachment endpoints documentation [#2882](https://github.com/DataDog/datadog-api-client-ruby/pull/2882)

### Added
* Cloud SIEM - Add instantaneousBaseline to anomaly detection options [#2998](https://github.com/DataDog/datadog-api-client-ruby/pull/2998)
* Add new endpoints for Code Coverage summary information [#2997](https://github.com/DataDog/datadog-api-client-ruby/pull/2997)
* [Workflow Automation] Add allowedValues to InputSchemaParameters [#2996](https://github.com/DataDog/datadog-api-client-ruby/pull/2996)
* Adding when full option to the Memory Buffer options as well [#2994](https://github.com/DataDog/datadog-api-client-ruby/pull/2994)
* Add OpenAPI documentation for cache property in dedupe processor in observability pipelines  [#2993](https://github.com/DataDog/datadog-api-client-ruby/pull/2993)
* Adding Buffer options to Observability Pipeline Destinations [#2981](https://github.com/DataDog/datadog-api-client-ruby/pull/2981)
* Add Descriptions for OCI Integrations Endpoint OpenAPI Spec [#2974](https://github.com/DataDog/datadog-api-client-ruby/pull/2974)
* Sync rum-replay endpoints with backend for public documentation [#2969](https://github.com/DataDog/datadog-api-client-ruby/pull/2969)
* Add OpenAPI documentation for security monitoring content packs endpoints [#2968](https://github.com/DataDog/datadog-api-client-ruby/pull/2968)
* Create OpenAPI for incidents config postmortem templates [#2965](https://github.com/DataDog/datadog-api-client-ruby/pull/2965)
* Add case-management-project resource type for restriction policies [#2961](https://github.com/DataDog/datadog-api-client-ruby/pull/2961)
* Add OpenAPI documentation for case-rapid-api relationship endpoints [#2957](https://github.com/DataDog/datadog-api-client-ruby/pull/2957)
* Add new products to usage API docs for ccm_spend_monitored_pro and ccm_spend_monitored_ent [#2954](https://github.com/DataDog/datadog-api-client-ruby/pull/2954)
* Expose use_legacy_search_syntax flag in the Observability Pipelines API [#2951](https://github.com/DataDog/datadog-api-client-ruby/pull/2951)
* Add Project and NotificationRule API specs for Case Management [#2950](https://github.com/DataDog/datadog-api-client-ruby/pull/2950)
* Added spec for flex_logs_starter [#2949](https://github.com/DataDog/datadog-api-client-ruby/pull/2949)
* Update api spec with additional monitor notification presets [#2948](https://github.com/DataDog/datadog-api-client-ruby/pull/2948)
* Add public patch DORA deployment endpoint [#2945](https://github.com/DataDog/datadog-api-client-ruby/pull/2945)
* Add On-Call Trigger to Workflow Automation Public API [#2943](https://github.com/DataDog/datadog-api-client-ruby/pull/2943)
* Add UpdateFlakyTestState endpoint to Flaky Test Management API [#2941](https://github.com/DataDog/datadog-api-client-ruby/pull/2941)
* Update api spec with additional monitor notification presets [#2939](https://github.com/DataDog/datadog-api-client-ruby/pull/2939)
* Add order_by field to timeseries widget request schema [#2936](https://github.com/DataDog/datadog-api-client-ruby/pull/2936)
* Add budget validation endpoints [#2935](https://github.com/DataDog/datadog-api-client-ruby/pull/2935)
* Remove x-unstable property from security findings Jira issues endpoints [#2934](https://github.com/DataDog/datadog-api-client-ruby/pull/2934)
* Add tags support to Logs Indexes API [#2933](https://github.com/DataDog/datadog-api-client-ruby/pull/2933)
* Add OpenAPI specification for ServiceNow integration [#2932](https://github.com/DataDog/datadog-api-client-ruby/pull/2932)
* Add support for routes in datadog logs destination [#2929](https://github.com/DataDog/datadog-api-client-ruby/pull/2929)
* Create OpenAPI for HAMR endpoints [#2927](https://github.com/DataDog/datadog-api-client-ruby/pull/2927)
* Create OpenAPI for incidents config global endpoints [#2926](https://github.com/DataDog/datadog-api-client-ruby/pull/2926)
* Add Synthetics suites CRUD endpoints [#2925](https://github.com/DataDog/datadog-api-client-ruby/pull/2925)
* security_monitoring - Document rules bulk export [#2920](https://github.com/DataDog/datadog-api-client-ruby/pull/2920)
* Adding datastream to Open Search destination and adding Auth Strategy for Observability Pipeline API [#2919](https://github.com/DataDog/datadog-api-client-ruby/pull/2919)
* Add OpenAPI for entity risk score api  [#2918](https://github.com/DataDog/datadog-api-client-ruby/pull/2918)
* Create OpenAPI for SLO status endpoint [#2917](https://github.com/DataDog/datadog-api-client-ruby/pull/2917)
* Add OpenAPI specification for collab-general service [#2916](https://github.com/DataDog/datadog-api-client-ruby/pull/2916)
* Add missing incident attachments documentation [#2911](https://github.com/DataDog/datadog-api-client-ruby/pull/2911)
* Add Network Path Monitors to API Docs [#2909](https://github.com/DataDog/datadog-api-client-ruby/pull/2909)
* Update metrics all-tags endpoint documentation [#2906](https://github.com/DataDog/datadog-api-client-ruby/pull/2906)
* Add Status Pages API specs [#2896](https://github.com/DataDog/datadog-api-client-ruby/pull/2896)
* Add `custom/rulesets` endpoints [#2890](https://github.com/DataDog/datadog-api-client-ruby/pull/2890)
* Add Synthetics suites CRUD endpoints [#2878](https://github.com/DataDog/datadog-api-client-ruby/pull/2878)
* Add suppressions to SensitiveDataScannerRule resource [#2873](https://github.com/DataDog/datadog-api-client-ruby/pull/2873)
* Support decimal sample_rate for RUM retention filters [#2829](https://github.com/DataDog/datadog-api-client-ruby/pull/2829)

### Changed
* [SDTEST-3293] Add history field to flaky test management API [#2982](https://github.com/DataDog/datadog-api-client-ruby/pull/2982)
* Make id required in patch status pages request schemas, id and attributes required in post/patch status pages request schemas [#2952](https://github.com/DataDog/datadog-api-client-ruby/pull/2952)
* Fix GetBudget endpoint to return BudgetWithEntries instead of BudgetValidationRequest [#2942](https://github.com/DataDog/datadog-api-client-ruby/pull/2942)
* Update permissions in docs api for apm retention filters [#2937](https://github.com/DataDog/datadog-api-client-ruby/pull/2937)
* Vulnerabilities-SBOM endpoints GA - Remove `x-unstable` [#2921](https://github.com/DataDog/datadog-api-client-ruby/pull/2921)
* Add pagination and sorting parameters on suppression list [#2903](https://github.com/DataDog/datadog-api-client-ruby/pull/2903)
* Changed Metric SLO to support SLI specification [#2790](https://github.com/DataDog/datadog-api-client-ruby/pull/2790)

### Deprecated
* Mark restricted_roles as deprecated [#2914](https://github.com/DataDog/datadog-api-client-ruby/pull/2914)

## 2.49.0/2026-01-15

### Added
* Add subtest for synthetics multistep tests [#2901](https://github.com/DataDog/datadog-api-client-ruby/pull/2901)
* feat - Add data-quality alert monitor type support [#2899](https://github.com/DataDog/datadog-api-client-ruby/pull/2899)
* Add a new end point that allows the SPA recommendation to be called without the shard parameter [#2892](https://github.com/DataDog/datadog-api-client-ruby/pull/2892)
* Add Critical Assets specs to security_monitoring feature [#2888](https://github.com/DataDog/datadog-api-client-ruby/pull/2888)
* Add new Observability Pipelines components [#2883](https://github.com/DataDog/datadog-api-client-ruby/pull/2883)
* Specify accepted types for UpsertRows values [#2876](https://github.com/DataDog/datadog-api-client-ruby/pull/2876)
* Add subtest for synthetics multistep tests [#2865](https://github.com/DataDog/datadog-api-client-ruby/pull/2865)
* Add `query` param in rules list endpoint [#2857](https://github.com/DataDog/datadog-api-client-ruby/pull/2857)
* Add Security Findings Public API beta endpoints [#2844](https://github.com/DataDog/datadog-api-client-ruby/pull/2844)
* Add bar chart widget to Dashboards API [#2816](https://github.com/DataDog/datadog-api-client-ruby/pull/2816)
* Update distribution and heatmap's `markers` ,`num_buckets` properties and allowed request/query [#2815](https://github.com/DataDog/datadog-api-client-ruby/pull/2815)
* Add region_filter_configs and is_global_location_enabled to v2 GCP API [#2808](https://github.com/DataDog/datadog-api-client-ruby/pull/2808)

### Deprecated
* Update docs for Security Finding API endpoints [#2897](https://github.com/DataDog/datadog-api-client-ruby/pull/2897)

### Removed
* Revert - Update specs for AWS account updates and creation for CCM configs [#2886](https://github.com/DataDog/datadog-api-client-ruby/pull/2886)

### Fixed
* remove duplicate sync_enabled field for PATCH Reference Tables request schema [#2789](https://github.com/DataDog/datadog-api-client-ruby/pull/2789)

## 2.48.0/2026-01-08

### Added
* Add new bits_ai usage attribution type to Usage Attribution Public API Documentation [#2875](https://github.com/DataDog/datadog-api-client-ruby/pull/2875)
* Add Product Analytics Server-Side Events API endpoint [#2870](https://github.com/DataDog/datadog-api-client-ruby/pull/2870)
* Update /api/v2/cases endpoint to add custom attributes support [#2868](https://github.com/DataDog/datadog-api-client-ruby/pull/2868)
* Documentation for team notifications API [#2864](https://github.com/DataDog/datadog-api-client-ruby/pull/2864)
* [RQ-7160] Add llm_spans and deprecate llm_observability [#2850](https://github.com/DataDog/datadog-api-client-ruby/pull/2850)
* Add display_name to Observability Pipeline processors [#2848](https://github.com/DataDog/datadog-api-client-ruby/pull/2848)
* Add a new includeDiscovered query parameter to Software Catalog APIs [#2845](https://github.com/DataDog/datadog-api-client-ruby/pull/2845)
* Add routes for managing On-Call user notification rules [#2843](https://github.com/DataDog/datadog-api-client-ruby/pull/2843)
* Add anomaly detection options to security monitoring rules [#2841](https://github.com/DataDog/datadog-api-client-ruby/pull/2841)
* Remove preview/unstable tags from GitHub team sync and connections endpoints [#2839](https://github.com/DataDog/datadog-api-client-ruby/pull/2839)
* Added spec for flex_stored_logs [#2834](https://github.com/DataDog/datadog-api-client-ruby/pull/2834)
* Add documentation for synthetics global variable jsonpatch endpoint [#2794](https://github.com/DataDog/datadog-api-client-ruby/pull/2794)

### Changed
* Remove steps from certain expected synthetics api response [#2874](https://github.com/DataDog/datadog-api-client-ruby/pull/2874)
* Add documentation for GET, POST, PATCH, and DELETE api/v2/incidents/incident_id/attachments endpoints [#2819](https://github.com/DataDog/datadog-api-client-ruby/pull/2819)

## 2.47.0/2025-12-17

### Changed
* Mark Incident Impact Endpoints stable [#2840](https://github.com/DataDog/datadog-api-client-ruby/pull/2840)
* Vulnerability Management - Update ListVulnerabilities endpoint query params and response schema [#2832](https://github.com/DataDog/datadog-api-client-ruby/pull/2832)
* Update specs for AWS account updates and creation for CCM configs [#2825](https://github.com/DataDog/datadog-api-client-ruby/pull/2825)
* add suppression version history [#2801](https://github.com/DataDog/datadog-api-client-ruby/pull/2801)
* Add processors groups to Observability Pipelines [#2760](https://github.com/DataDog/datadog-api-client-ruby/pull/2760)

### Added
* Update security finding triage specs [#2833](https://github.com/DataDog/datadog-api-client-ruby/pull/2833)
* Add routes for managing On-Call user notification channels [#2828](https://github.com/DataDog/datadog-api-client-ruby/pull/2828)
* Add host field to Post an event V2 API [#2826](https://github.com/DataDog/datadog-api-client-ruby/pull/2826)
* Add `GET /api/v2/apm/services` endpoint to public documentation [#2823](https://github.com/DataDog/datadog-api-client-ruby/pull/2823)
* Dashboards - Add semantic_mode support to FormulaAndFunctionMetricQueryDefinition [#2817](https://github.com/DataDog/datadog-api-client-ruby/pull/2817)
* Cloud SIEM - Add instantaneousBaseline feature parameter. [#2814](https://github.com/DataDog/datadog-api-client-ruby/pull/2814)
* Add new fields to usage metering api spec [#2812](https://github.com/DataDog/datadog-api-client-ruby/pull/2812)
* update geomap widget definition about `conditional_format` and `text_formats` and view focus [#2806](https://github.com/DataDog/datadog-api-client-ruby/pull/2806)
* Add new endpoint for listing rules for a gate [#2792](https://github.com/DataDog/datadog-api-client-ruby/pull/2792)

### Removed
* Tag security findings Jira endpoints as unstable [#2821](https://github.com/DataDog/datadog-api-client-ruby/pull/2821)

### Fixed
* Add field attribute to the Workload Protection hash action [#2798](https://github.com/DataDog/datadog-api-client-ruby/pull/2798)

## 2.46.0/2025-12-08

### Added
* On-Call Add positioned schedule policy target [#2802](https://github.com/DataDog/datadog-api-client-ruby/pull/2802)
* Introduced new APIs to manage team hierarchy links [#2793](https://github.com/DataDog/datadog-api-client-ruby/pull/2793)
* Add Row Update Endpoints to Reference Tables API spec [#2783](https://github.com/DataDog/datadog-api-client-ruby/pull/2783)
* Add incident management seats  to spec [#2780](https://github.com/DataDog/datadog-api-client-ruby/pull/2780)
* Support provisioning teams from external sources [#2779](https://github.com/DataDog/datadog-api-client-ruby/pull/2779)
* security_monitoring - Add signalOutput field to ThreatHuntingJobResponseAttributes schema [#2777](https://github.com/DataDog/datadog-api-client-ruby/pull/2777)
* Add filter.scope to Monitor Notification Rules [#2774](https://github.com/DataDog/datadog-api-client-ruby/pull/2774)
* Add Support for Monitor Assets [#2765](https://github.com/DataDog/datadog-api-client-ruby/pull/2765)
* Add api specs for deployment gates [#2724](https://github.com/DataDog/datadog-api-client-ruby/pull/2724)

### Changed
* Add Security Finding Ticketing endpoints [#2796](https://github.com/DataDog/datadog-api-client-ruby/pull/2796)
* Flatten file_metadata response schema to avoid OneOf unmarshaling issues [#2782](https://github.com/DataDog/datadog-api-client-ruby/pull/2782)

### Fixed
* obs_pipelines: make google auth optional [#2787](https://github.com/DataDog/datadog-api-client-ruby/pull/2787)

## 2.45.0/2025-11-14

### Added
* Add suppression tags [#2768](https://github.com/DataDog/datadog-api-client-ruby/pull/2768)
* Add new summary keys for new standalone billing dimensions [#2764](https://github.com/DataDog/datadog-api-client-ruby/pull/2764)
* Add Bits AI Investigations and On-Call to  API specs [#2761](https://github.com/DataDog/datadog-api-client-ruby/pull/2761)
* Add `PreviewCatalogEntities` [#2757](https://github.com/DataDog/datadog-api-client-ruby/pull/2757)
* Sync 'audience_management.yaml' files with backend [#2755](https://github.com/DataDog/datadog-api-client-ruby/pull/2755)
* Dashboards - Add on_call_events datasources [#2754](https://github.com/DataDog/datadog-api-client-ruby/pull/2754)
* 📝 [LOGSAC-1298] Add logs-pipeline type to restriction policy OpenAPI spec [#2748](https://github.com/DataDog/datadog-api-client-ruby/pull/2748)
* Security Monitoring - Update Signal Archive Reasons [#2746](https://github.com/DataDog/datadog-api-client-ruby/pull/2746)
* Add New Serverless Summary Entries to Api Spec [#2731](https://github.com/DataDog/datadog-api-client-ruby/pull/2731)
* Add metric namespace config filters to V2 GCP API [#2729](https://github.com/DataDog/datadog-api-client-ruby/pull/2729)
* Add specs for v2 eventbridge API [#2726](https://github.com/DataDog/datadog-api-client-ruby/pull/2726)
* Add last_login_time to Users v2 API [#2712](https://github.com/DataDog/datadog-api-client-ruby/pull/2712)
* Add Team Connection API Documentation [#2710](https://github.com/DataDog/datadog-api-client-ruby/pull/2710)
* Add Static Analysis Rules Endpoints [#2708](https://github.com/DataDog/datadog-api-client-ruby/pull/2708)

### Deprecated
* [api-spec] Mark PATCH /api/v2/incidents/incident_id/attachments endpoint as deprecated [#2766](https://github.com/DataDog/datadog-api-client-ruby/pull/2766)
* [METEXP-2068] Deprecate api/v1/search Endpoint [#2762](https://github.com/DataDog/datadog-api-client-ruby/pull/2762)

### Changed
* Rename historical job API endpoints to threat hunting [#2744](https://github.com/DataDog/datadog-api-client-ruby/pull/2744)

## 2.44.0/2025-10-27

### Added
* Add endpoints for Software Composition Analysis [#2743](https://github.com/DataDog/datadog-api-client-ruby/pull/2743)
* Add support for `Schema Processor` in `Logs Pipelines` [#2723](https://github.com/DataDog/datadog-api-client-ruby/pull/2723)
* Add new DeleteAssignee endpoint to Error Tracking APIs [#2717](https://github.com/DataDog/datadog-api-client-ruby/pull/2717)
* document agentless GCP scan options CRUD endpoints [#2714](https://github.com/DataDog/datadog-api-client-ruby/pull/2714)
* Document `/api/v2/roles/templates`  [#2703](https://github.com/DataDog/datadog-api-client-ruby/pull/2703)
* Add Reference Tables API spec [#2702](https://github.com/DataDog/datadog-api-client-ruby/pull/2702)
* Add blockedRequestPatterns to synthetics browser test options [#2696](https://github.com/DataDog/datadog-api-client-ruby/pull/2696)
* Add `BulkDeleteDatastoreItems` to Datastore API spec [#2695](https://github.com/DataDog/datadog-api-client-ruby/pull/2695)
* Add some missing Workload Protection agent rule fields [#2694](https://github.com/DataDog/datadog-api-client-ruby/pull/2694)
* Add AzureScanOptions to agentless scanning API [#2692](https://github.com/DataDog/datadog-api-client-ruby/pull/2692)
* Add conditional recipients to notification rule [#2688](https://github.com/DataDog/datadog-api-client-ruby/pull/2688)
* Documenting the new Flaky Test Management API endpoint for public beta [#2665](https://github.com/DataDog/datadog-api-client-ruby/pull/2665)

### Fixed
* fix edge case with periods in keys [#2722](https://github.com/DataDog/datadog-api-client-ruby/pull/2722)
* Update the summary name for get a tag pipeline ruleset. [#2718](https://github.com/DataDog/datadog-api-client-ruby/pull/2718)

### Changed
* Include mention to new scanned-assets-metadata endpoint on container images v1 endpoint [#2721](https://github.com/DataDog/datadog-api-client-ruby/pull/2721)
* Include mention to new scanned-assets-metadata endpoint on hosts v1 endpoint [#2720](https://github.com/DataDog/datadog-api-client-ruby/pull/2720)
* security_monitoring - Add indexes to deprecate index in ruleQuery [#2715](https://github.com/DataDog/datadog-api-client-ruby/pull/2715)
* Add support for vulnerability management - Add ListScannedAssetsMetadata new endpoint and update existing ones [#2713](https://github.com/DataDog/datadog-api-client-ruby/pull/2713)
* Update description, operationId and examples for tag pipeline and custom allocation rules [#2709](https://github.com/DataDog/datadog-api-client-ruby/pull/2709)

## 2.43.0/2025-09-30

### Added
* Add API Key ID to rum application response [#2690](https://github.com/DataDog/datadog-api-client-ruby/pull/2690)
* Add suppression list query string parameter [#2689](https://github.com/DataDog/datadog-api-client-ruby/pull/2689)
* Add datastore trigger to workflows public API  [#2686](https://github.com/DataDog/datadog-api-client-ruby/pull/2686)
* Add Google PubSub destination to the Observability Pipelines API [#2677](https://github.com/DataDog/datadog-api-client-ruby/pull/2677)
* Add API spec for AWS Integrations standard and resource collection IAM permissions [#2674](https://github.com/DataDog/datadog-api-client-ruby/pull/2674)
* Publish new incident impact APIs [#2670](https://github.com/DataDog/datadog-api-client-ruby/pull/2670)
* Add product analytics to FormulaAndFunctionEventsDataSource [#2669](https://github.com/DataDog/datadog-api-client-ruby/pull/2669)
* Add sequence detection to security monitoring rules [#2666](https://github.com/DataDog/datadog-api-client-ruby/pull/2666)
* Add Public Delete Dora Events Endpoints [#2649](https://github.com/DataDog/datadog-api-client-ruby/pull/2649)

### Fixed
* Remove any references to synthetics test suites [#2681](https://github.com/DataDog/datadog-api-client-ruby/pull/2681)

### Changed
* Add tag pipeline, custom allocation rule and get cloud account by id for AWS/Azure/GCP configs APIs [#2664](https://github.com/DataDog/datadog-api-client-ruby/pull/2664)

## 2.42.0/2025-09-15

### Added
* Add Query Parameters to ListOrgConnections Endpoint [#2663](https://github.com/DataDog/datadog-api-client-ruby/pull/2663)
* Add Incident Notification Rules Public Spec [#2658](https://github.com/DataDog/datadog-api-client-ruby/pull/2658)
* Update v1 and v2 GCP API specs to support `monitored_resource_configs` [#2656](https://github.com/DataDog/datadog-api-client-ruby/pull/2656)
* Add action datastore API [#2636](https://github.com/DataDog/datadog-api-client-ruby/pull/2636)
* Security Monitoring - Make hasOptionalGroupByFields updatable [#2594](https://github.com/DataDog/datadog-api-client-ruby/pull/2594)

### Deprecated
* Promote unstable aws v2 APIs and deprecate v1 [#2655](https://github.com/DataDog/datadog-api-client-ruby/pull/2655)

### Changed
* Allow to send batches of events in pipelines API [#2639](https://github.com/DataDog/datadog-api-client-ruby/pull/2639)

## 2.41.0/2025-09-09

### Added
* Add Incident Notification Template Public Docs [#2651](https://github.com/DataDog/datadog-api-client-ruby/pull/2651)
* Add Cross Org API to Open API specs [#2650](https://github.com/DataDog/datadog-api-client-ruby/pull/2650)
* Add readonly ID of synthetics test steps [#2646](https://github.com/DataDog/datadog-api-client-ruby/pull/2646)
* Create Cloud SIEM histsignals endpoints [#2645](https://github.com/DataDog/datadog-api-client-ruby/pull/2645)
* Security Monitoring - Validation Endpoint for Suppressions [#2642](https://github.com/DataDog/datadog-api-client-ruby/pull/2642)
* Update Get All Notification Rules API docs to include pagination, sorting, and filtering params [#2640](https://github.com/DataDog/datadog-api-client-ruby/pull/2640)
* Security Monitoring - Related Suppressions for a Rule [#2638](https://github.com/DataDog/datadog-api-client-ruby/pull/2638)
* Extend Widget time schema with support for hide_incomplete_cost_data [#2625](https://github.com/DataDog/datadog-api-client-ruby/pull/2625)
* Add SDS rule `should_save_match` field [#2623](https://github.com/DataDog/datadog-api-client-ruby/pull/2623)
* Add spec for Agentless GetAwsScanOptions [#2620](https://github.com/DataDog/datadog-api-client-ruby/pull/2620)
* Add DNAP Spark Pod Autosizing service to API client [#2614](https://github.com/DataDog/datadog-api-client-ruby/pull/2614)
* Add version parameter to synthetic test trigger ci endpoint [#2613](https://github.com/DataDog/datadog-api-client-ruby/pull/2613)
* Document Error Tracking public APIs [#2611](https://github.com/DataDog/datadog-api-client-ruby/pull/2611)
* Add docs for 404 not found error in cost-onboarding-api [#2606](https://github.com/DataDog/datadog-api-client-ruby/pull/2606)
* Adds async Scorecard outcomes batch update endpoint [#2597](https://github.com/DataDog/datadog-api-client-ruby/pull/2597)
* Update v2 API spec to reflect default AWS metric collection behavior [#2588](https://github.com/DataDog/datadog-api-client-ruby/pull/2588)

### Fixed
* Security Monitoring - Fix payload of Validation Endpoint for Suppressions [#2647](https://github.com/DataDog/datadog-api-client-ruby/pull/2647)
* [CCA-938][CCC-883] Audit existing CCM endpoints in OpenAPI spec [#2602](https://github.com/DataDog/datadog-api-client-ruby/pull/2602)
* Add enum Dataset type to Dataset API spec [#2600](https://github.com/DataDog/datadog-api-client-ruby/pull/2600)
* Correct Error Response of Metric Tag Cardinalities Endpoint [#2591](https://github.com/DataDog/datadog-api-client-ruby/pull/2591)

### Changed
* Update public cost permissions [#2622](https://github.com/DataDog/datadog-api-client-ruby/pull/2622)
* Add Product Scales support to RUM v2 Applications API [#2604](https://github.com/DataDog/datadog-api-client-ruby/pull/2604)

## 2.40.0/2025-08-12

### Added
* Add Flex_Logs_Compute_XL to API Spec [#2585](https://github.com/DataDog/datadog-api-client-ruby/pull/2585)
* Support Host and IaC finding types in security notifications  [#2584](https://github.com/DataDog/datadog-api-client-ruby/pull/2584)
* New keys for summary public endpoint for Event Management Correlation product [#2580](https://github.com/DataDog/datadog-api-client-ruby/pull/2580)
* Add log autosubscription tag filters config to aws v2 API [#2576](https://github.com/DataDog/datadog-api-client-ruby/pull/2576)
* Extended List Findings API to expose resource related Private IP Addresses to details [#2569](https://github.com/DataDog/datadog-api-client-ruby/pull/2569)
* update metrics.yaml for ListMetricAssets and include Dashboard info [#2564](https://github.com/DataDog/datadog-api-client-ruby/pull/2564)
* Support Cloud SIEM scheduled rules in API client [#2561](https://github.com/DataDog/datadog-api-client-ruby/pull/2561)
* Uncomment edit dataset block, add dataset limitations into endpoint descriptions  [#2559](https://github.com/DataDog/datadog-api-client-ruby/pull/2559)
* Add `text` field in synthetics search endpoint [#2558](https://github.com/DataDog/datadog-api-client-ruby/pull/2558)
* Adding all action connection types to public API [#2557](https://github.com/DataDog/datadog-api-client-ruby/pull/2557)
* Document case management attributes endpoints [#2554](https://github.com/DataDog/datadog-api-client-ruby/pull/2554)
* add AP2 endpoint for On-Call Paging [#2551](https://github.com/DataDog/datadog-api-client-ruby/pull/2551)
* Flag IP case action [#2549](https://github.com/DataDog/datadog-api-client-ruby/pull/2549)
* Add DNS specs for Cloud Network Monitoring API [#2547](https://github.com/DataDog/datadog-api-client-ruby/pull/2547)

### Fixed
* Split Dataset into separate request and response objects, mark unstable [#2568](https://github.com/DataDog/datadog-api-client-ruby/pull/2568)
* Disables some tests to avoid fails as the service is disabled [#2563](https://github.com/DataDog/datadog-api-client-ruby/pull/2563)
* OP make 'support_rules' field in parse_grok processor optional [#2552](https://github.com/DataDog/datadog-api-client-ruby/pull/2552)

### Deprecated
* Deprecate signals triage v1 endpoints [#2565](https://github.com/DataDog/datadog-api-client-ruby/pull/2565)

## 2.39.0/2025-07-14

### Added
* Add Datasets API to Open API Spec  [#2528](https://github.com/DataDog/datadog-api-client-ruby/pull/2528)
* Add support for vulnerability management - GetSBOMsList new endpoint and update existing ones [#2527](https://github.com/DataDog/datadog-api-client-ruby/pull/2527)
* Add spreadsheet to restriction_policy specs [#2521](https://github.com/DataDog/datadog-api-client-ruby/pull/2521)
* Adds missing /api/v1/synthetics/tests/search spec [#2514](https://github.com/DataDog/datadog-api-client-ruby/pull/2514)
* Add API spec for AWS Integrations IAM permissions [#2508](https://github.com/DataDog/datadog-api-client-ruby/pull/2508)
* New keys added for multiple products [#2506](https://github.com/DataDog/datadog-api-client-ruby/pull/2506)
* Add extractFromEmailBody step for synthetics browser test [#2503](https://github.com/DataDog/datadog-api-client-ruby/pull/2503)
* Add support for `Array Processor` in `Logs Pipelines` [#2501](https://github.com/DataDog/datadog-api-client-ruby/pull/2501)
* Document Cloud Cost Management GCP endpoints publicly [#2450](https://github.com/DataDog/datadog-api-client-ruby/pull/2450)

### Changed
* Update template variable schemas with type field in dashboards and shared dashboards endpoints for group by template variables [#2502](https://github.com/DataDog/datadog-api-client-ruby/pull/2502)

## 2.38.0/2025-06-30

### Fixed
* Synthetics mobile test `message` field is now required [#2500](https://github.com/DataDog/datadog-api-client-ruby/pull/2500)
* Make dns port be string and number [#2484](https://github.com/DataDog/datadog-api-client-ruby/pull/2484)

### Security
* Remove caseIndex from historical jobs api spec [#2499](https://github.com/DataDog/datadog-api-client-ruby/pull/2499)

### Changed
* Update events intake specs for v2 Events post endpoint [#2495](https://github.com/DataDog/datadog-api-client-ruby/pull/2495)

### Added
* Update Incident API specs to include `is_test` in `POST /incidents` and incidents response [#2494](https://github.com/DataDog/datadog-api-client-ruby/pull/2494)
* Add App Key Registration API  [#2488](https://github.com/DataDog/datadog-api-client-ruby/pull/2488)
* Add Monitor Template API [#2425](https://github.com/DataDog/datadog-api-client-ruby/pull/2425)

### Deprecated
* Deprecate SLO metadata fields in api spec [#2454](https://github.com/DataDog/datadog-api-client-ruby/pull/2454)

## 2.37.0/2025-06-24

### Fixed
* Fix basic auth requirements [#2481](https://github.com/DataDog/datadog-api-client-ruby/pull/2481)

### Added
* Microsoft Sentinel Public API support [#2479](https://github.com/DataDog/datadog-api-client-ruby/pull/2479)
* Add the AP2 datacenter. [#2477](https://github.com/DataDog/datadog-api-client-ruby/pull/2477)

## 2.36.0/2025-06-23

### Fixed
* Fix basic auth requirements [#2481](https://github.com/DataDog/datadog-api-client-ruby/pull/2481)
* Add support for the api_security detection rule type [#2476](https://github.com/DataDog/datadog-api-client-ruby/pull/2476)

### Added
* Microsoft Sentinel Public API support [#2479](https://github.com/DataDog/datadog-api-client-ruby/pull/2479)
* Add hash field to actions in CWS agent rules [#2470](https://github.com/DataDog/datadog-api-client-ruby/pull/2470)
* Add custom fields to Rule update/validate API public documentation. [#2466](https://github.com/DataDog/datadog-api-client-ruby/pull/2466)
* SDCD-1142: adding `custom_tags` optional attribute to DORA API spec [#2451](https://github.com/DataDog/datadog-api-client-ruby/pull/2451)
* Add sampling fields to SDS spec [#2447](https://github.com/DataDog/datadog-api-client-ruby/pull/2447)
* Add API spec for team hierarchy APIs [#2420](https://github.com/DataDog/datadog-api-client-ruby/pull/2420)

### Changed
* Update events intake specs for v2 Events post endpoint [#2460](https://github.com/DataDog/datadog-api-client-ruby/pull/2460)

## 2.35.0/2025-06-16

### Fixed
* Fix generation for additionalProperties containers [#2469](https://github.com/DataDog/datadog-api-client-ruby/pull/2469)

### Changed
* Add billing read permission [#2456](https://github.com/DataDog/datadog-api-client-ruby/pull/2456)
* Update DORA endpoints [#2434](https://github.com/DataDog/datadog-api-client-ruby/pull/2434)

### Added
* Add `form` field for `multipart/form-data` HTTP API tests [#2452](https://github.com/DataDog/datadog-api-client-ruby/pull/2452)
* Add new endpoint to upsert/list/delete custom kinds [#2445](https://github.com/DataDog/datadog-api-client-ruby/pull/2445)
* Add spec for team on-call endpoint [#2443](https://github.com/DataDog/datadog-api-client-ruby/pull/2443)
* Add support for all subtypes in multistep steps [#2415](https://github.com/DataDog/datadog-api-client-ruby/pull/2415)
* Added new optional field definition to include more detail in findings for '/api/v2/posture_management/findings'  [#2413](https://github.com/DataDog/datadog-api-client-ruby/pull/2413)
* Exposing set action on Terraform V2 [#2412](https://github.com/DataDog/datadog-api-client-ruby/pull/2412)
* Add monitor draft status field [#2410](https://github.com/DataDog/datadog-api-client-ruby/pull/2410)
* Add rum application to restriction policy [#2292](https://github.com/DataDog/datadog-api-client-ruby/pull/2292)

## 2.34.0/2025-05-28

### Fixed
* add `include` parameter to On-Call team rules test [#2426](https://github.com/DataDog/datadog-api-client-ruby/pull/2426)
* fix On-Call spec [#2417](https://github.com/DataDog/datadog-api-client-ruby/pull/2417)
* Fix frozen string errors again, more durably this time [#2407](https://github.com/DataDog/datadog-api-client-ruby/pull/2407)
* Fix incorrect pattern for url [#2399](https://github.com/DataDog/datadog-api-client-ruby/pull/2399)

### Added
* Add support for Datadog Events as a data source for rules [#2421](https://github.com/DataDog/datadog-api-client-ruby/pull/2421)
* Add public APIs to search DORA events [#2418](https://github.com/DataDog/datadog-api-client-ruby/pull/2418)
* Adding endpoints to manage Resource Evaluation Filters [#2411](https://github.com/DataDog/datadog-api-client-ruby/pull/2411)
* Add Sev0 as a supported incident severity [#2403](https://github.com/DataDog/datadog-api-client-ruby/pull/2403)
* Share timerestriction object [#2397](https://github.com/DataDog/datadog-api-client-ruby/pull/2397)
* add On-Call Paging spec [#2391](https://github.com/DataDog/datadog-api-client-ruby/pull/2391)

## 2.33.0 / 2025-05-01

### Fixed
* Set required properties for schedules in OnCall API by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2342
* Update On-Call Escalation policies endpoints schemas and description by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2353
### Added
* Update NDM GetInterfaces documentation to add get_ip_addresses param by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2330
* Add OnCall Escalation Policy v2 endpoints by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2341
* datadog_integration_gcp_sts Add Support for IsPerProjectQuotaEnabled for GCP STS Service Accounts  by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2349
* Complete Observability Pipelines API by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2358
* Add budgeting endpoints by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2337
### Changed
* Add Monitor Notification Rules v2 API by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2317
* Remove `uuidtools` while maintaining validation logic by @AlexMooney in https://github.com/DataDog/datadog-api-client-ruby/pull/2320

## New Contributors
* @AlexMooney made their first contribution in https://github.com/DataDog/datadog-api-client-ruby/pull/2320

**Full Changelog**: https://github.com/DataDog/datadog-api-client-ruby/compare/v2.32.0...v2.33.0

## 2.32.0 / 2025-04-14

### Fixed
* Change `type` to enum to discriminate included items in the response of `ListCatalogEntity` by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2298
* Deprecate options from logs aggregate API public spec by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2306
* change a category in enum for datadog_appsec_waf_custom_rule by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2300
### Added
* Include new rum types in Usage_metering Yaml by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2296
* Adding new UT apm_error_events keys in summary endpoint by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2290
* Add more triggers for workflow automation by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2301
* Add specs for Cloud Network Monitoring API by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2310
* Add more Security Monitoring Data Source enum values by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2305
* Add componentOf field to Service, Queue, and Datastore V3 Software Catalog definitions by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2308
* Add 'mute_buttons' argument to slack channel definition by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2312
* Add Observability Pipelines API  by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2311
* add rum slo bugfix by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2319
* Add trace_rate support to APM retention filter APIs by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2324
* Update NDM GetInterfaces documentation to add ip_addresses attribute by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2323
* Add assertRequests browser step type by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2328
* Add user behavior case actions in API spec by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2327
### Changed
* Remove OpenAPI enum enforcement of Service Definition v2dot2 type field from service definition endpoint by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2294
* Add on-call schedules endpoint by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2313


**Full Changelog**: https://github.com/DataDog/datadog-api-client-ruby/compare/v2.31.1...v2.32.0

## 2.31.1 / 2025-03-11

### Changed
* Remove meta from RUM retention filters APIs by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2286


**Full Changelog**: https://github.com/DataDog/datadog-api-client-ruby/compare/v2.31.0...v2.31.1

## 2.31.0 / 2025-03-11

### Fixed
* Remove `javascript` browser variable type by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2235
* Additional rules to inject openapi type by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2255
* Fix `ListCatalogEntity` pagination endpoint to use correct offset value by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2271
### Added
* add new related_assets filter query parameter to the get a list of metrics V2 API by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2200
* Add actions and groupSignalsBy field in detection rules API by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2237
* Add Workflows CRUD Public API Endpoints by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2226
* Add endpoint to retrieve Security Monitoring rule version history by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2206
* Adds override_existing_configurations and include_actively_queried_configurations to bulk tag config endpoint by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2246
* Add `number_format` to each formula in widget by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2248
* Add `trend` support for `cell_display_mode` by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2245
* Add support for span id remapper in logs pipelines processors by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2256
* Add evaluation_window and keep_alive for Security monitoring rule by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2257
* Add `extractedValuesFromScript` to multistep API tests by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2261
* Update timezone for cumulative window by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2260
* Document Agentless AWS scan options routes by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2268
* Create types for app builder queries explicitly, remove experimental flag by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2239
* Document Agentless AWS on demand routes by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2272
* Add quality_issues to monitor schema on monitor search API by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2274
* Introduce public v2 endpoints for Application Security by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2262
* Add delete log index to public API by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2273
* Add v2 endpoints for RUM retention filters. by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2270
* Added storage class information to the S3 archive destination by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2279
### Changed
* Revert GetSBOM to `x-unstable` by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2240
* Update documentation with account filtering info for aws_cur_config endpoints by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2251
* Update sharing APIs to match server by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2259
* Update Vulnerabilities endpoints documentation by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2263
### Deprecated
* Deprecate API management endpoints by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2250


**Full Changelog**: https://github.com/DataDog/datadog-api-client-ruby/compare/v2.30.0...v2.31.0

## 2.30.0 / 2025-02-05

### Fixed
* Modify owner properties to be a string by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2227
### Added
* Add UT breakdown for fargate_container_profiler billing dimension by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2157
* Add synthetics browser step public_id field by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2029
* Add support for vulnerability management  by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2158
* add start_date to suppression APIs by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2122
* Add CSM Coverage Analysis API specs by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2164
* Add allow_self_lockout to documentation by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2171
* Ephemeral Infra_host new keys in summary endpoint by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2174
* Update app builder API by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2168
* Add meta and source fields to JSONAPIErrorItem by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2167
* Add CSM Agentless Read Endpoint by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2165
* Update rum doc to include new usage types by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2177
* add cost monitor type to API Spec by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2188
* Add Action Connection API for Workflow Automation by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2175
* Add `type` in Data Deletion API by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2193
* Add a cost monitor example by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2198
* Add `provider_name` attribute to pipelines API by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2179
* Add support for vulnerability management - GetSBOM new endpoint by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2192
* Remove preview status for GetBillingDimensionMapping endpoint by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2205
* Add encryption field to logs archive destination by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2203
* Add tags and description to logs pipelines by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2208
* Publish security notification rules API endpoints by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2201
* Publish app builder API documentation by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2181
* update public document with configuration event type by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2217
* Add support for Entity kind API by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2222
* Rename `embeddedQueries` attribute to `queries` in app builder api by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2223
### Changed
* Fix specification for Azure metric filtering by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2161
* Change allow_self_lockout from string to bool by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2176
* remove flag Beta for cost-by-tag endpoint by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2213
* Added Support for Workflow Webhooks Public API by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2218
* Vulnerabilities endpoints GA - Remove `x-unstable` by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2224

## New Contributors
* @anmarchenko made their first contribution in https://github.com/DataDog/datadog-api-client-ruby/pull/2172

**Full Changelog**: https://github.com/DataDog/datadog-api-client-ruby/compare/v2.29.1...v2.30.0

## 2.29.1 / 2024-12-17

### Fixed
* Fix additionalproperties generation issue in models by @nkzou in https://github.com/DataDog/datadog-api-client-ruby/pull/2145
### Added
* Adds accepted reasons for archiving signal by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2009
* Add usage type breakdown for error tracking billing dimension by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2090
* Add Historical Job endpoints to Datadog API spec by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2089
* Add new keys for CWS Fargate Task in summary usage and usage attribution endpoints by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2094
* Add missing measures for SLOs data source by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2095
* Create AWS Integrations v2 API spec by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1846
* Add step_functions as valid enum for v1 AWS tag filter spec by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2102
* Fix authz scope descriptions by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2112
* Updated OpenAPI logs_pattern_query to support Patterns for any attribute by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2111
* Add API specification for events intake v2 by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2053
* Data Deletion Endpoints Documentation by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2097
* Add `exitIfSucceed` to multistep API tests by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2138
* Security Monitoring Rule - Add the updatedAt field in the SecurityMonitoringStandardRuleResponse by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2114
* add docs for pagination in /api/v2/metrics endpoint by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2021
* Add daily as a valid enum for SLOReportInterval by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2149
* Add new product Code Security host for summary endpoint and UA endpoints by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2116
* Add CSM Agents Read Endpoint by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2147
* Add app builder API spec by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2141
### Changed
* Fix spelling error for bindings by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2091
* Revert the earlier spelling change by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2096
* Remove mobile device ids and make all device ids simple string by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2108
* Remove support for `namespace_filters.include/exclude_all` in v2 AWS Integrations API by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2110
* Add running pipelines on custom pipelines API by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2105
### Removed
* Remove unnecessary field in list stream column config by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2150
### Deprecated
* Remove `/api/v2/cost/enabled` by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2135

## New Contributors
* @bthuilot made their first contribution in https://github.com/DataDog/datadog-api-client-ruby/pull/2144

**Full Changelog**: https://github.com/DataDog/datadog-api-client-ruby/compare/v2.28.1...v2.29.1

## 2.28.1 / 2024-11-07

### Fixed
* Fix Toplist widget's stacked display style - remove legend as required field by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2030
* Remove user fields that are unsupported by the Incidents API by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2043
* Fix Synthetics batch status by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2084
### Added
* Add MSTeams integration metadata info by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2045
* Add `code_analysis_sa_committers_hwm` and `code_analysis_sca_committers_hwm` to UsageMetering by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2046
* Update GCP API Spec to support `is_resource_change_collection_enabled` by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2049
* Add vulnerability type to Findings API by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2048
* Update Documentation for Data Stream Monitoring by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2055
* Add LLM Observability to ListStreamSource by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2054
* Add synthetics stepDetail.allowFailure and stepDetail.failure by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2064
* Integrate incident types into Incidents API documentation by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2047
* Add `use_recommended_keywords` attribute to sensitive data scanner rule spec by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2075
* Add domain allowlist endpoints by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2072
* Add v2 endpoints for RUM custom metrics. by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2076
* Documentation for beta /v2/usage/billing_dimension_mapping by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1995
* Add `alwaysExecute` and `exitIfSucceed` to Synthetics steps by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2085
* Add metric_namespace_configs to GCP v2 API by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2087
### Changed
* Edit Naming for v2 Microsoft Teams Integration Endpoints by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2044
* Change the mobile device ids from enum to string by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2042
* Mark Cost Attribution end_month parameter as not required by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2027
* Allow for any type for additionalProperties in HTTPLogItem by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2062
* Make some amendments to the new mobiles schema by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2061
* Make value be oneOf number or string by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2077
* Add examples for resources for Cloudflare by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2070
### Removed
* Remove deprecated estimated usage types for usage attribution by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2068
### Deprecated
* Deprecate two sds metadata fields by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2060
* Delete `api/v2/cost/aws_related_accounts` from spec by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2078
* Deprecate `api/v2/cost/enabled` by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2080


**Full Changelog**: https://github.com/DataDog/datadog-api-client-ruby/compare/v2.27.1...v2.28.1

## 2.27.1 / 2024-10-02

### Fixed
* change schema used in FastlyServicesResponse by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2020
* Update configuration for frozen-string-literal by @HParker in https://github.com/DataDog/datadog-api-client-ruby/pull/1971
### Added
* Allow Table Widget requests to specify text replace formatting in dashboards by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1993
* Add documentation for Data Jobs Monitoring summary keys by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1997
* Update estimate docs with realtime changes by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2024
* Ensure clients can handle empty oneOf objects by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2022
* Add referenceTables field to security monitoring endpoints by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2017
* Add UA documentation for new DJM usage_type by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2018
* Add v2 endpoints for MS Teams Integration by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2026
* Add documention for OCI Integration by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2033
* Add schema for mobile test by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2010
* Add Synthetics endpoint to fetch uptimes in API spec by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1984
### Changed
* Split the synthetics request port field into a oneOf by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2005
* Remove unused field `color` in `TeamUpdateAttributes` by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1998
* Powerpack add support for prefix and available values by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2011
* Update v2 metrics list endpoint filter by metric type to use metric type category by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/2025

## New Contributors
* @HParker made their first contribution in https://github.com/DataDog/datadog-api-client-ruby/pull/1971

**Full Changelog**: https://github.com/DataDog/datadog-api-client-ruby/compare/v2.26.1...v2.27.1

## 2.26.1 / 2024-09-11

### Fixed
* Handle models with `v[0-9]` in name when loading them by @skarimo in https://github.com/DataDog/datadog-api-client-ruby/pull/2002
### Added
* Add new synthetics HTTP javascript assertion by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1939
* Dashboards - Toplist widget style - Add palette by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1992


**Full Changelog**: https://github.com/DataDog/datadog-api-client-ruby/compare/v2.26.0...v2.26.1

## 2.26.0 / 2024-09-04

### Fixed
* Add `is_totp` and `is_fido` to Synthetic global variables by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1910
### Added
* Add `api_key` and `name` to `CloudflareAccountResponseAttributes`. by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1953
* Add `api_key` and `name` to `FastlyAccountUpdateRequestAttributes`. by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1954
* Add `opsgenie_api_key` to `OpsgenieServiceResponseAttributes`. by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1955
* Add `category` and `remote_config_read_enabled` to `APIKeyCreateAttributes`, and add `LeakedKey`. by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1956
* Allow 4 group-bys for pattern viz by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1963
* add url attribute to metrics assets v2 api by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1965
* Add editable field to suppression rule by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1874
* Add `num_flex_logs_retention_days` field to logs_indexes api spec by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1967
* Software catalog openapi spec by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1962
### Changed
* enable additionalProperties by default and check when false by @amaskara-dd in https://github.com/DataDog/datadog-api-client-ruby/pull/1959
* allow variables in port by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1940
* Fix VFTs and extracted local variables enum types by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1928
* Changed Widget time schema to add support for new fixed_span and live_span object by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1951
### Deprecated
* mark groupby_simple_monitor as deprecated by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1981


**Full Changelog**: https://github.com/DataDog/datadog-api-client-ruby/compare/v2.25.0...v2.26.0

## 2.25.0 / 2024-08-12

### Fixed
* fix monitor enum by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1897
* dashboards add support for time-slice SLOs by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1898
* Make modified by field nullable for get all API keys by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1903
* Add `409 Conflict` to `CreateGlobalVariable` by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1914
### Added
* add cross org uuids to timeseries query by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1865
* Add network performance monitor type to API spec by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1875
* Document `force_delete_dependencies` for synthetics test deletion by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1869
* Support metric filtering in integration azure GET, PUT APIs by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1880
* add enableProfiling and enableSecurityTesting options by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1890
* Add convert rule JSON to terraform to Datadog API Spec. by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1867
* add changes for datadog partner program to estimated cost and billable usage APIs by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1871
* Add type as a required field for the different basic auth types by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1882
* Adding Network Device Monitoring API Documentation by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1877
* Security Monitoring - Support anomaly threshold detection method by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1895
* update hourly usage API docs for partner program by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1904
* Add resource_type query param to authn mapping spec by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1845
* Add rum stream to API definition by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1909
* Support `incident_analytics` enum in dashboard widget `FormulaAndFunctionEventsDataSource` data sources by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1918
* update usage summary API docs for partner program by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1917
* update historical_cost and projected_cost for partner program by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1907
* Add custom cost endpoints to public API documentation by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1919
* Update documentation for Cloud SIEM Analyzed Logs by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1921
* Update documentation for App Sec SCA by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1912
* Add trigger API documentation for workflow automation by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1887
* Add PUT endpoint to scorecards APIs by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1929
* Documentation for new device tags endpoints by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1923
* Update documentation for Flex Logs Starter by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1937
### Changed
* add mfa_enabled field and change created_at type to datetime by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1938
### Deprecated
* Deprecate `ListAWSRelatedAccounts` by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1913

## New Contributors
* @amaskara-dd made their first contribution in https://github.com/DataDog/datadog-api-client-ruby/pull/1902

**Full Changelog**: https://github.com/DataDog/datadog-api-client-ruby/compare/v2.24.0...v2.25.0

## 2.24.0 / 2024-07-01

### Fixed
* Security Monitoring - Define specific payload for rule validation/testing by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1843
* Remove the maximum limitation for the synthetics renotify_interval monitor option by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1847
* Add bodyHash as a synthetics assertion type. by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1848
* Add missing attributes envelope in ListAPIs response by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1856
### Added
* Allow the usage of the filters field when creating an agent rule by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1824
* Add tileDef sort attribute by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1826
* Add Security Monitoring rule test endpoint by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1839
* Add originalFileName field to the SyntheticsTestRequestBodyFile definition by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1844
* Add support for API management ListAPIs by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1851
* Add elementsOperator to json path assertion for synthetic HTTP tests by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1862
* Add /api/v2/org_configs specs by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1861
* Update docs for RU Rollout New and Deprecated Keys planned for Oct 1st by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1873
* Add option for wait step in multistep api tests by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1872
### Changed
* Monitor priority can have custom ranges and be null by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1870

## New Contributors
* @tim-chaplin-dd made their first contribution in https://github.com/DataDog/datadog-api-client-ruby/pull/1784
* @jack-edmonds-dd made their first contribution in https://github.com/DataDog/datadog-api-client-ruby/pull/1866

**Full Changelog**: https://github.com/DataDog/datadog-api-client-ruby/compare/v2.23.0...v2.24.0

## 2.23.0 / 2024-05-22

### Fixed
* fix case search documentation by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1805
### Added
* Add support variablesFromScript in Synthetics API test by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1807
* Add JSONSchema assertion support to API and multistep tests by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1782
* add 1 day logs to usage api docs by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1811
* Update UserTeamIncluded to include teams by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1816
* Security Monitoring - Make Default Tags available in the response by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1823
* Add flex logs storage tier by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1825
### Changed
* Rename the Cloud Workload Security tag to CSM Threats by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1815


**Full Changelog**: https://github.com/DataDog/datadog-api-client-ruby/compare/v2.22.0...v2.23.0

## 2.22.0 / 2024-04-11

### Fixed
* Update Cleanup script to use GCP STS endpoint by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1762
* Add include data to get team memberships response by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1748
### Added
* Add `ci-pipeline-fingerprints` field in v2.2 by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1768
* Add validation endpoint for Security Monitoring Rules by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1787
* Add UA documentation for online_archive and incident_management by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1789
* Mark `unit` as nullable by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1791
* Add query_interval_seconds to time-slice SLO condition parameters by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1793
* Support providing files for the file upload feature when creating a Synthetic API test by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1792
* Adding SLO Reporting API Documentation by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1764
* Security Monitoring Suppression - Add data_exclusion_query field by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1797
* aws api adding extended and deprecating old resource collection field by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1795
### [**Breaking**] Changed
* Add Team relationship to AuthNMappings by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1726
### Deprecated
* Remove deprecated /api/v1/usage/attribution by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1778
* Deprecate legacy hourly usage metering endpoints by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1774


**Full Changelog**: https://github.com/DataDog/datadog-api-client-ruby/compare/v2.21.0...v2.22.0

## 2.21.0 / 2024-03-13

### Fixed
* Move under common tag Case Management by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1728
* Include user data with team membership resource by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1724
* Disable additionalProperties for Downtime Schedule UpdateRequest oneOfs by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1733
* Fix ListServiceDefinitions pagination information by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1756
### Added
* Case Management Public API documentation by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1708
* Make grpc steps available for synthetics api multisteps tests by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1727
* Add cloud run filter to GCP v1 and v2 spec by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1705
* add ASM serverless to usage metering API docs by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1736
* Add new products to usage API docs by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1739
* Adds support for `ListMetricAssets` endpoint by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1745
* Add support for new CRUD agent rules endpoints by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1751
* Add documentation for workflow usage attribution by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1757
* Add Custom Destinations Public API by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1761
### Changed
* Update spec for DORA Metrics Incident endpoint by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1725
### Deprecated
* Deprecate the pattern property for SDS Standard Pattern Attributes by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1752
* Deprecate Incident Services endpoints by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1763

## New Contributors
* @antonio-ramadas-dd made their first contribution in https://github.com/DataDog/datadog-api-client-ruby/pull/1760

**Full Changelog**: https://github.com/DataDog/datadog-api-client-ruby/compare/v2.20.0...v2.21.0

## 2.20.0 / 2024-02-06

### Fixed
* Add test support for file parameters by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1700
* Security Monitoring Suppressions - Make expiration date nullable in update payload by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1709
### Added
* Security Monitoring - Add API support for suppression rules by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1696
* Document support for BYDAY in SLO corrections by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1701
* Add missing optional field env in DORA API endpoints by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1702
* Add compressedProtoFile field to SyntheticsTestRequest by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1699
* Add daily limit reset options to logs indexes api by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1703
* Add support for API management API by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1698
* Add pagination helper for team memberships by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1712
* Increase limit on allowed number of graphs in split graph widget by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1717
### Deprecated
* Mark dashboard 'is_read_only' and 'restricted_roles' properties as deprecated by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1688


**Full Changelog**: https://github.com/DataDog/datadog-api-client-ruby/compare/v2.19.0...v2.20.0

## 2.19.0 / 2024-01-10

### Added
* Add priority field to SDS rule and standard-pattern by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1664
* Document new `resource_collection` and `is_security_command_center_enabled` fields in GCP APIs by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1665
* Add SAML attributes by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1656
* Security Monitoring - Support custom third party rules by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1682
* Add public API support for time-slice SLOs by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1674
* Add included_keyword_configuration field to SDS rule by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1685
* Update Documentation for APM DevSecOps by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1686
### Changed
* Mark v1 downtime endpoints as deprecated by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1679
* Adding Cloud Cost Management API Documentation by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1672
* Add support for Cloudflare API `zone` and `resource` fields by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1684


**Full Changelog**: https://github.com/DataDog/datadog-api-client-ruby/compare/v2.18.0...v2.19.0

## 2.18.0 / 2023-12-12

### Fixed
* Fix Powerpack schema by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1613
### Added
* Add support for projected-cost endpoint by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1598
* Document missing incident fields by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1617
* Add active billing dimensions to usage metering by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1637
* Add Cost Attribution To Usage Metering Public Beta Documentation by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1622
* Update spec to include new DORA API endpoints by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1636
* Add support to patch Synthetics test with partial data using JSON Patch by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1630
* Document new api/app key schemas by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1616
* Document new field `filters` for `CloudWorkloadSecurityAgentRule` by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1638
* Live and historical custom timeseries docs by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1628
* Add week_to_date and month_to_date to widget livespan by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1631
* Document `included_keywords` in `ListStandardPatterns` response by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1641
* Document fields `remote_config_read_enabled` and `category` by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1639
* Update Azure Spec to include Resource Collection by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1646
* Allow creation of Application Security detection rules from the v2 API by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1648
* Add Okta Integration APIs by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1629
* Remove unstable flag for Events v2 api by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1653


**Full Changelog**: https://github.com/DataDog/datadog-api-client-ruby/compare/v2.17.0...v2.18.0

## 2.17.0 / 2023-11-15

### Fixed
* Remove notify_no_data default by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1595
* Fix SecurityMonitoringSignalAttribute field name by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1602
* Fix for inflection when your absolute filepath happens to match `v[0-9]` by @ienders in https://github.com/DataDog/datadog-api-client-ruby/pull/1618
* Fix typo in service definition field by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1615
### Added
* Update documentation for Cloud SIEM by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1587
* Add containers API spec by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1588
* Add serverless apm to usage attribution api by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1593
* Document missing parameters by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1552
* Powerpack Live Span Support by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1600
* Add Amazon EventBridge endpoints to AWS Integration API by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1589
* Add Container App filters to Azure API by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1571
* Add UUID format support by @HantingZhang2 in https://github.com/DataDog/datadog-api-client-ruby/pull/1606
* Add new UA products to usage metering docs by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1604
* Add scorecards endpoints  by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1610
* Document top list widget style by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1596
* Add optional group-bys support to security signals by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1611
### Changed
* Add Beta Banner to Send Pipeline Events Endpoint by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1601
* Remove endpoint for mute or unmute a finding and add support for bulk mute findings endpoint by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1597

## New Contributors
* @ienders made their first contribution in https://github.com/DataDog/datadog-api-client-ruby/pull/1618

**Full Changelog**: https://github.com/DataDog/datadog-api-client-ruby/compare/v2.16.0...v2.17.0

## 2.16.0 / 2023-10-16

### Fixed
* Fix schema for query scalar API by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1542
* Remove the application key from CreateCIAppPipelineEvent endpoint by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1551
* Document 403 on team endpoints by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1559
* Powerpack improve group_widget object by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1572
* Remove escalation message default by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1585
### Added
* Add split graph widget to dashboard schema  by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1529
* Update public docs for CSM Enterprise and CSPM by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1539
* Add serverless apps to usage and usage attribution by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1557
* Add Network Device Monitoring Netflow to usage by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1565
* Add Powerpacks endpoints to public api spec by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1540
* Add account-tags to GCP Service Account Attributes by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1550
* Add powerpack widget to dashboard schema by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1567
* Add custom schedule to monitor scheduling options by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1553
* Service Catalog support service definition schema v2.2 by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1577
* Powerpack pagination and test fixes by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1581
* Add support for container images endpoint by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1580
* Add global IP ranges to spec by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1250
### Changed
* Add APM retention filter api documentation by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1528
* Update request requirements of CI Visibility public pipelines write API by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1561
* Add get APM retention filter endpoint by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1563
* Remove beta label notice on create pipeline API endpoint by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1579


**Full Changelog**: https://github.com/DataDog/datadog-api-client-ruby/compare/v2.15.0...v2.16.0

## 2.15.0 / 2023-09-14

### Fixed
* Fix downtimes monitor relationship id schema type by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1524
### Added
* Add trace_stream to dashboard ListStreamSource by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1499
* Add pagination extension to SLO corrections by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1509
* Adding aas count to the documentation for summary and hourly usage endpoints by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1511
* Add pagination extension to SLOs by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1510
* Add pagination extension to monitors by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1512
* Add pagination extension to synthetics tests by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1516
* Add 'style' to sunburst requests by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1515
* Add pagination extension to notebook by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1517
* Add support for dashboard listing pagination parameters by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1521
* Add pagination parameters to downtimes listing by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1523
* Add pagination extension to user list by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1522
* Add pagination extension to team listing by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1525
* Remove private beta for Downtimes v2 by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1519
* Update v1 monitor api docs to exclude downtimes v2 by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1534
* Add timing scope for response time assertions by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1526
* Add Formula and Function query support to heatmap widgets by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1535
* Add synthetics mobile application testing to usage metering API by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1531


**Full Changelog**: https://github.com/DataDog/datadog-api-client-ruby/compare/v2.14.0...v2.15.0

## 2.14.0 / 2023-08-23

### Fixed
* Update team schemas by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1470
* Mark downtime v2 start response as required by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1482
* Document new properties and fix security monitoring schemas by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1469
* Add missing CI App fields `page` and `test_level` by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1448
### Added
* Update stated limit for api/v2/metrics from 14 days to 30 days by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1476
* Add missing sensitive data scanner fields by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1466
* Add Workflow Executions to usage metering API by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1478
* Add missing `type` field for OnDemandConcurrencyCap response by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1468
* Add CI Visibility Intelligent Test Runner to usage metering API by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1477
* Add custom_links to distribution widget schema by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1485
* Add usage field `region` by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1486
* Add `message` field to audit logs response by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1488
* Add `tags` field to dashboard list response by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1487
* API specs for user team memberships by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1495
* Document `EQUAL` comparator by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1498
* Add persistCookies option synthetics test request by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1497
* Expose sds_scanned_bytes_usage in usage attribution API by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1501
* Add support in azure integration endpoint for app service plan filters/cspm/custom metrics by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1496
* Add APM and USM usage attribution type by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1494
* Document new attributes for team models by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1492
* Add retry support  by @HantingZhang2 in https://github.com/DataDog/datadog-api-client-ruby/pull/1502

## New Contributors
* @HantingZhang2 made their first contribution in https://github.com/DataDog/datadog-api-client-ruby/pull/1502

**Full Changelog**: https://github.com/DataDog/datadog-api-client-ruby/compare/v2.13.0...v2.14.0

## 2.13.0 / 2023-07-20

### Fixed
* Set the right object creation in pagination by @therve in https://github.com/DataDog/datadog-api-client-ruby/pull/1437
* Spans API docs update by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1442
* Fix filter indexes parameter in logs search by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1447
* Fix Spans endpoint schemas by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1462
### Added
* Add support for geomap widget using response_type `event_list` by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1427
* Add support for the spans API endpoints by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1431
* Add a new field additional_query_filters to formula and function slo query by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1443
* Add support for `enable_custom_metrics` in Confluent Account by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1440
* Add missing `id` attribute for Confluent Account Response by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1446
* Fix downtimes v2 schema and add missing field `canceled` by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1451
* Add cloud_cost data source and query definition to dashboards by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1452
* Add missing cloud workload security fields by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1457
* Add `integration_id` field for dashboard list item by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1461
* Add events response fields `message` and `status` by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1459
* Add missing `GetRUMApplications` response field `id` by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1458
* Add missing service definition fields by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1460
* Add overlay type to Dashboards WidgetDisplayType by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1463
* Update IP ranges with remote configuration section by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1465
* Add missing `relationships` to UsersInvitations response by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1467
* Added optional field filters when creating a cloud configuration rule by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1471
### Changed
* Add downtime v2 API in private beta by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1388
* Mark `access_role` as nullable by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1449


**Full Changelog**: https://github.com/DataDog/datadog-api-client-ruby/compare/v2.12.0...v2.13.0

## 2.12.0 / 2023-06-27

### Fixed
* Mark `restricted_roles` as nullable in monitor update request by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1403
* Mark additional usage fields as `nullable` by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1411
* Updated findings api error responses by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1391
* Mark usage metering field `lines_indexed` as `nullable` by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1417
* Update dashboard widget axis field descriptions by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1401
* Fix `CreateGCPSTSAccount` return code and update tests by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1422
* Fix `CreateGCPSTSAccount` response status code by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1425
* Add missing descriptions for authorization scopes in public docs  by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1423
* Fix pattern definition by @therve in https://github.com/DataDog/datadog-api-client-ruby/pull/1429
* Update CI Visibility pipelines write API endpoint fields by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1428
### Added
* Add support for mute findings endpoint by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1376
* Expose `database-monitoring` monitor type by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1255
* Add endpoint to get Synthetics default locations by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1410
* Add usage metering RUM Roku fields by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1418
* Add usage metering fields for AWS and Azure cloud cost management by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1419
* Add support for CI Visibility create pipeline events endpoint by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1413
* Add isUndefined synthetics assertion operator by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1421
* Add missing Synthetics and Metrics Scope descriptions by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1424
### Changed
* Team name and handle length updates by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1398
### Deprecated
* mark v1 GCP APIs as deprecated by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1414


**Full Changelog**: https://github.com/DataDog/datadog-api-client-ruby/compare/v2.11.0...v2.12.0

## 2.11.0 / 2023-05-31

### Fixed
* Fix oneOf handling of integer by floats by @therve in https://github.com/DataDog/datadog-api-client-ruby/pull/1340
* Mark usage fields as nullable by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1342
* Properly mark usage fields as nullable by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1358
* Remove read only attributes from team create and update by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1363
* Remove duplicate unparsed attribute declaration by @skarimo in https://github.com/DataDog/datadog-api-client-ruby/pull/1381
### Added
* Expose `include_breakdown` param for v2 hourly_usage by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1333
* Add support for deserializing `additionalProperties` in GO client by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1324
* Add new grpc assertions for Synthetics tests by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1339
* add additional_query_filters to slo widget  by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1351
* Add `customer_impact_scope` to fields by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1349
* Add notify_end_states and notify_end_types options to downtime by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1353
* Add snapshot timestamp to GetFinding by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1365
* Support schema version parameter in Get and List Service Definition endpoints by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1367
* Add Application Vulnerability Management to usage metering API by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1368
* Add formula and function slo query to dash widgets by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1373
* Add secure field to Synthetics Browser Test variables and update docs by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1372
* Add MatchingDowntime to monitor schema and with_downtimes parameter to GetMonitor by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1380
* Add auth scopes for the `service_definition` endpoints by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1385
* Update documentation for observability pipeline bytes usage attribution by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1377
* Add option to obfuscate extracted values from Synthetics multistep tests by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1378
* Add support for GCP STS endpoints by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1371
* Add `sort` field to List Stream Widget's request query by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1394
### Changed
* Update spec to change findings limit and security monitoring menu order by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1335
* Require teams_manage scope for creating and deleting teams by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1352
* Update team name and handle length restrictions by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1395
### Deprecated
* Deprecate note for Incident Teams endpoints by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1357


**Full Changelog**: https://github.com/DataDog/datadog-api-client-ruby/compare/v2.10.0...v2.11.0

## 2.10.0 / 2023-04-18

### Fixed
* Fix application_security_host_top99p usage field by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1284
* Mark `resource_type` attribute as required for Confluent Account by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1305
* Fix spec errors caught with prism validation by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1319
* Fix spans/logs custom metrics delete operation responses by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1326
### Added
* Add support for Incident Todo APIs by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1272
* Add supported relations in restriction policy  by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1280
* Add parameter to downtime API for returning creator info by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1283
* Publish the new ingested timeseries metrics for usage attribution by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1269
* Add tags field to dashboard API spec by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1277
* Add pagination support to SearchIncidents by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1294
* Add service catalog v2.1 schema by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1288
* Add team API specs by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1286
* Add spans metrics API endpoints specification by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1295
* Add universal service monitoring to usage metering API by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1299
* Add a new contact type in service catalog api for schema v2 and v2.1 by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1303
* Add pagination support for the GET service_definitions endpoint by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1308
* Publish logs forwarding fields in summary usage API by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1307
* Add compressedJsonDescriptor to Synthetics gRPC tests by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1306
* Add region field and note about multiregion start by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1287
* Add AP1 support by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1314
* Add support for shared dashboards endpoints by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1300
### Deprecated
* Deprecate audit logs usage by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1316
### Security
* Simplify content type parsing by @therve in https://github.com/DataDog/datadog-api-client-ruby/pull/1285

## New Contributors
* @jonhyman made their first contribution in https://github.com/DataDog/datadog-api-client-ruby/pull/1289
* @petergoldstein made their first contribution in https://github.com/DataDog/datadog-api-client-ruby/pull/1291

**Full Changelog**: https://github.com/DataDog/datadog-api-client-ruby/compare/v2.9.0...v2.10.0

## 2.9.0 / 2023-03-14

### Fixed
* Don't raise error on unhandled keys by @therve in https://github.com/DataDog/datadog-api-client-ruby/pull/1259
* Rename hash attribute by @therve in https://github.com/DataDog/datadog-api-client-ruby/pull/1264
### Added
* Add restriction policy APIs by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1238
* Support RUM data source in Query API and fix aggregators by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1246
* Add endpoint to get and set on demand concurrency cap for Synthetics by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1242
* Publish IP allowlist APIs by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1231
* Expose Flutter fields to rum product in the meter usage API by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1251
* Add profiled fargate tasks to usage attribution by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1256
* Add cipipeline stream to ListStreamSource by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1222
* Add application_security to security monitoring rule type enum by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1254
* Add `ci_pipelines` enum to `FormulaAndFunctionEventsDataSource` by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1267
* Add citest stream to ListStreamSource by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1260
* Add `logs_issue_stream` enum to `ListStreamSource` by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1268
* Add support for Incident Integration Metadata APIs by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1257
* Add SLO to GRACE API spec by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1275
* Add audit trail to usage metering API by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1274


**Full Changelog**: https://github.com/DataDog/datadog-api-client-ruby/compare/v2.8.0...v2.9.0

## 2.8.0 / 2023-02-15

### Fixed
* Set hosts versions as `type any` by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1240
### Added
* Add orchestrator section in IP ranges by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1232
* Add Cloud Cost Management fields to Usage Metering endpoints by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1236
* Add cloud-cost as a supported query data source by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1228
* Add Cloud Cost And Container Excl Agent Usage Fields by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1241
* Add SLO status and error budget remaining to search API by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1245
* Add `sort` field to SLOListWidgetQuery by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1243


**Full Changelog**: https://github.com/DataDog/datadog-api-client-ruby/compare/v2.7.0...v2.8.0

## 2.7.0 / 2023-02-08

### Fixed
* Mark timeseries values as nullable by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1197
* Add namespaces attribute and rename excluded_attributes in SDS Public API by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1209
* Set macV as `type any` by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1224
### Added
* Add httpVersion option to Synthetics API tests by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1202
* Add deprecationDate to security monitoring rule response by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1203
* Add new group by configuration to list stream widget by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1199
* Add synthetics advanced scheduling by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1188
* Add notification preset enum field to monitor options by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1206
* Add support for Cloudflare integration API by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1205
* Add support for Fastly account API by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1131
* Add monitor configuration policies by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1208
* Support is_cspm_enabled field in GCP integrations by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1217
* Add run workflow widget to dashboard schema by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1210
* Add new missing enum values for `aggregation` and `detectionMethod` by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1226
* Add region to estimated cost and historical cost response by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1227
* Add Usage Metering container_excl_agent_usage fields by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1229
* Add event_stream fields to dashboard list stream widget by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1230
### Changed
* Move Service account create from users to service accounts by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1214


**Full Changelog**: https://github.com/DataDog/datadog-api-client-ruby/compare/v2.6.0...v2.7.0

## 2.6.0 / 2023-01-11

### Fixed
* Remove incorrect required fields from CloudConfigurationComplianceRuleOptions by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1181
* Update CI Visibility types of BucketResponse schema by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1183
* Fix logs aggregate integer facets by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1190
### Added
* Add support for query scalar and timeseries endpoints by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1178
* Add estimated rum sessions usage types to UA enums by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1173
* Update API spec to allow primary timeframe, target, and warning by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1186
* Add Usage Metering Cont Usage fields by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1187
* Add secure field to synthetics config variables by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1189
* Add Support for Incident Management Search API by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1153
* Add TOTP parameters to Synthetics test options by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1193
### Changed
* Remove indexed logs from Usage Attribution by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1192
* Remove pagination parameter from CI visibility aggregate endpoints by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1196


**Full Changelog**: https://github.com/DataDog/datadog-api-client-ruby/compare/v2.5.0...v2.6.0

## 2.5.0 / 2022-12-20

### Fixed
* Fix method redefined warnings by @therve in https://github.com/DataDog/datadog-api-client-ruby/pull/1154
* Add missing response fields to MTD usage attribution endpoint by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1160
* Fix missing field in Synthetics tests authentication configuration by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1164
* Mark `hosts` response version fields as nullable by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1162
### Added
* Add fields for CSPM GCP usage by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1136
* Add offset and limit parameter to SLO correction API by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1142
* Add documentation for Logs Pipelines ReferenceTableLogsLookupProcessor  by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1141
* Adding new field for the usage metering infra hosts by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1145
* Add `include_percentiles` field in Logs Custom Metrics by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1124
* Add OAuth support for Synthetics tests by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1148
* Add new billable summary fields by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1158
* RUM Applications Management API add client_token by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1144
* Support GRPC unary calls in Synthetics by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1155
* Add style object to dashboard widget formulas by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1170
* Add enable_samples monitor option by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1171
* Update security_monitoring endpoints for cloud_configuration rules by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1172
* Add support for sensitive data scanner APIs by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1167
* Add synthetics_parallel_testing to Usage Metering API by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1174
* Synthetics add pagination params to get all tests endpoint by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1175


**Full Changelog**: https://github.com/DataDog/datadog-api-client-ruby/compare/v2.4.0...v2.5.0

## 2.4.0 / 2022-11-16

### Fixed
* Fix service catalog schema change by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1130
### Added
* Add support for CI Visibility API by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1109
* Add support for querying logs in Online Archives by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1100
* Add new SDS fields to usage API by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1110
* Remove Beta status for SLO history endpoint by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1113
* Update formula and function monitor enum datasource by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1118
* Add scheduling_options to monitor definition by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1119
* Appsec Fargate Public Documentation by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1121
* Adds noScreenshot to SyntheticsStep by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1123
* Add support for xpath assertions in synthetics tests by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1104
* Add bodyType to Synthetics request by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1127


**Full Changelog**: https://github.com/DataDog/datadog-api-client-ruby/compare/v2.3.0...v2.4.0

## 2.3.0 / 2022-10-24

### Fixed
* Add Default Rule ID in SignalRuleResponseQuery by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1096
* Remove incident's resolved attribute from update requests by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1098
* Fix event monitor created_at by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1099
* Fix spectral rules by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1102
### Added
* Add notify_by monitor option by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1089
* Add support for service definitions APIs by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1103
* Add support for confluent cloud integration by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1046
### Changed
* Validate models in BDD and cleanup serialization/deserialization of models by @skarimo in https://github.com/DataDog/datadog-api-client-ruby/pull/1045
### Deprecated
* Deprecate metric field of Security Monitoring Rules by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1107
* Add deprecation warnings to API and models by @therve in https://github.com/DataDog/datadog-api-client-ruby/pull/1111


**Full Changelog**: https://github.com/DataDog/datadog-api-client-ruby/compare/v2.2.0...v2.3.0

## 2.2.0 / 2022-10-03

### Fixed
* Refactor RuleQuery models by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1082
* Fix SearchSLO response structure by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1084
### Added
* Add ListActiveConfigurations endpoint and add new filter[queried] param to list tag configurations endpoint by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1017
* Add doesNotExist to synthetics operator enum by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1059
* Add TopologyMapWidget to dashboard schema by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1063
* Add Overall Status support to SLO Search API by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1065
* Add support for proxy usage by @skarimo in https://github.com/DataDog/datadog-api-client-ruby/pull/1069
* Add APM Fargate to Usage Metering API by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1058
* Add support for template variable multiselect in dashboards by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1068
* Add storage option to widget query definitions by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1072
* Add support for retrieving a security signal by ID by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1077
* Add support for signal correlation API by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1073
* Add support for SLO List widget by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1076
* Add new historical_cost endpoint, and update estimate_cost by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1071
* Add support for incident attachment APIs by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1083

## New Contributors
* @nkzou made their first contribution in https://github.com/DataDog/datadog-api-client-ruby/pull/1057
* @dependabot made their first contribution in https://github.com/DataDog/datadog-api-client-ruby/pull/1091

**Full Changelog**: https://github.com/DataDog/datadog-api-client-ruby/compare/v2.1.0...v2.2.0

## 2.1.0 / 2022-08-31

### Added
* Add support for digest auth in synthetics tests by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1021
* Add support for RUM application endpoints by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1022
* add priority parameters for dashboard monitor summary widget by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1026
* Add `logs_pattern_stream` to `list_stream` widget source by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1028
* Add group_retention_duration and on_missing_data monitor options by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1024
* Expose CSPM aws host count in Usage Metering API by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1041
* Add estimated ingested logs attribution by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1005
* Add org region to usage summary and billable usage summary by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1034
* add compression methods to metric payloads by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1001
* Add role relationships to RoleUpdateData by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1038
* Add `ci_tests` enum to FormulaAndFunctionEventsDataSource by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1035
* Add missing options and request option to synthetics test by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1027
* Add support for global variable from multistep synthetics tests by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/993
### Changed
* update deprecated usage attribution API docs to direct users to migra… by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1029
* [Synthetics] remove started form eventType enum by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1031


**Full Changelog**: https://github.com/DataDog/datadog-api-client-ruby/compare/v2.0.2...v2.1.0

## 2.0.2 / 2022-08-03

### Fixed
* Update Pagerduty operation `DeletePagerDutyIntegrationService` response status code by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1004
* Don't try to load model_base on eager_load by @skarimo in https://github.com/DataDog/datadog-api-client-ruby/pull/1018


**Full Changelog**: https://github.com/DataDog/datadog-api-client-ruby/compare/v2.0.1...v2.0.2

## 2.0.1 / 2022-08-02

### Fixed
* Configure Zeitwerk with absolute paths by @anakinj in https://github.com/DataDog/datadog-api-client-ruby/pull/1010

## New Contributors
* @anakinj made their first contribution in https://github.com/DataDog/datadog-api-client-ruby/pull/1010

**Full Changelog**: https://github.com/DataDog/datadog-api-client-ruby/compare/v2.0.0...v2.0.1

## 2.0.0 / 2022-08-01

### Fixed
* Add synthetics results api replay only tests by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/991
### Added
* Update usage attribution enums by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/966
* Add estimated ingested spans to usage attribution by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/981
* Add v2 Security monitoring signals triage operations. by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/972
* docs(dataviz): update Treemap widget definition with deprecated properties + updated description [VIZZ-2305] by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/992
* Add hourly usage v2 endpoint by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/977
* Add support for zstd compression by @therve in https://github.com/DataDog/datadog-api-client-ruby/pull/994
* Add metrics field in the RuleQuery by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/978
* Add support for Events V2 endpoint by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/954
* [RQ-2492]: Add custom_events to list of product families in hourly-usage api. by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1000
* Re-introduce Estimated Cost API by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/1006
* Move shared modules out and introduce code loader by @skarimo in https://github.com/DataDog/datadog-api-client-ruby/pull/989
### Changed
* Add description of metric type enums by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/982
* remove x-unstable property for usage attribution endpoints by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/990

## New Contributors
* @ganeshkumarsv made their first contribution in https://github.com/DataDog/datadog-api-client-ruby/pull/987

**Full Changelog**: https://github.com/DataDog/datadog-api-client-ruby/compare/v1.11.0...v2.0.0

## 1.11.0 / 2022-07-01

### Fixed
* Fix additionalProperties on SyntheticsAPITestResultData by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/935
* Fix synthetics vitals type by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/936
* Remove include_percentiles default by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/961
* Mark message as required for Synthetics tests by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/956
### Added
* Add include descendants to monthly and hourly usage attribution APIs by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/931
* Add v2 endpoints for Opsgenie Integration by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/918
* Add distribution points intake endpoint by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/916
* Add height and width params to graph snapshot by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/945
* Add support for defining histogram requests in Distribution widgets by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/929
* Add DowngradeOrg endpoint by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/947
* Add new options for new value detection type on security monitoring rules by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/939
* Add ci execution rule in Synthetics options by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/940
* Add SLO Search API endpoint  by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/856
* New usage metering endpoint for estimated cost by org by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/964
* Add estimated indexed spans usage attribution by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/963
* Handle raw  json for additionalProperties in typescript  by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/937
* Add Application Security Monitoring Hosts Attribution by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/965
* Add support for security monitoring rule dynamic criticality by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/951
* Update IP ranges with synthetics private locations section by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/968
* Add new products to billable summary by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/971
### Changed
* Remove unstable/beta note since Metrics Without Limits is GA by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/928
* Remove unstable marker on security list signal endpoint by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/944
* Update metric intake v2 accept response by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/969

## New Contributors
* @jybp made their first contribution in https://github.com/DataDog/datadog-api-client-ruby/pull/959

**Full Changelog**: https://github.com/DataDog/datadog-api-client-ruby/compare/v1.10.0...v1.11.0

## 1.10.0 / 2022-05-30

### Fixed
* Add support for nested additionalProperties by @therve in https://github.com/DataDog/datadog-api-client-ruby/pull/873
* Fix monitor search count generation by @therve in https://github.com/DataDog/datadog-api-client-ruby/pull/888
* Remove unused pararameter from authn mapping by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/891
* AuthN Mapping spec cleanup to match implementation by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/908
* Enable header matching in tests by @therve in https://github.com/DataDog/datadog-api-client-ruby/pull/920
### Added
* Add Historical Chargeback Summary endpoint by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/870
* Expose v2 usage endpoint for application security monitoring by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/883
* Add `rehydration_max_scan_size_in_gb` field to Logs Archives by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/879
* Add `mute_first_recovery_notification` option to downtime by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/850
* Add lambda traced invocations usage endpoint by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/889
* Expose new usage field for react sessions by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/892
* Add missing option and enum value for SecurityMonitoringRule by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/898
* Adds docs for metric estimate endpoint by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/880
* Allow additional log attributes by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/869
* Add v2 endpoint for submitting series by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/824
* Add `ci-tests` monitor type by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/897
* Add RUM settings schema to synthetics tests by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/906
* Add v1 signal triage endpoints by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/902
* Add connection to synthetics assertion type enum by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/911
* Add grpc subtype to synthetics tests by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/890
### Changed
* Remove unstable marker from SLO corrections API by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/917
### Deprecated
* Deprecate old usage apis by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/894


**Full Changelog**: https://github.com/DataDog/datadog-api-client-ruby/compare/v1.9.0...v1.10.0

## 1.9.0 / 2022-04-26

### Fixed
* Fix pagination for top avg metrics endpoint by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/814
* Rename models and APIs with IdP, AuthNMapping, AuthN, and IoT by @therve in https://github.com/DataDog/datadog-api-client-ruby/pull/825
* Fix oneOf object names by @jirikuncar in https://github.com/DataDog/datadog-api-client-ruby/pull/832
* Make type optional for synthetics basic auth model by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/840
* Fix camel case version of `ListSLOs` by @jirikuncar in https://github.com/DataDog/datadog-api-client-ruby/pull/860
* Set correct type for `tags` property by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/857
* Fix serialization of v2 models by @jirikuncar in https://github.com/DataDog/datadog-api-client-ruby/pull/875
### Added
* Add support for `ci-pipelines` monitor using Formulas and Functions by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/820
* Add aggregate endpoint for RUM by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/831
* Add  `median` aggregation functions to RUM and logs by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/838
* Add endpoint for validation of existing monitors by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/839
* Create new ListStreamSource types in order to deprecate ISSUE_STREAM by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/847
* [Query Value Widget] Add the timeseries background by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/837
* Add `restricted_roles` to Synthetics tests and private locations by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/849
* Add v2 SAML config IdP Metadata upload endpoint by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/855
* Support pagination in Python by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/861
* Support pagination in Ruby by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/865
* Add Usage API endpoint for observability-pipelines and add properties to v1 GetUsageSummary by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/835
### Changed
* Use HTTParty for API client by @skarimo in https://github.com/DataDog/datadog-api-client-ruby/pull/803
* Remove list_invalid_properties by @therve in https://github.com/DataDog/datadog-api-client-ruby/pull/871
### Removed
* Remove `lambda_usage` and `lambda_percentage` from usage API by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/827
* [dashboards] Removed `issue_stream` type from `ListStreamSource` by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/852


**Full Changelog**: https://github.com/DataDog/datadog-api-client-ruby/compare/v1.8.0...v1.9.0

## 1.8.0 / 2022-03-18

### Fixed
* Add nullable user relationships to incidents and use this relationship schema for `commander_user` by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/704
* Fix event intake response by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/763
* Fix type for `date` field in `LogsByRetentionMonthlyUsage` by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/775
* Fix org name maximum by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/805
### Added
* [Synthetics] Add missing option for SSL tests by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/767
* Add impossible travel detection method by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/770
* Add CI App usage endpoint and usage summary columns by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/774
* [RUM] Add search endpoints by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/773
* Add support for getting online archive usage by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/780
* Add endpoint for retrieving audit logs by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/779
* Add support for Error Tracking monitors by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/808
### Changed
* Move duplicate model code into base modules by @skarimo in https://github.com/DataDog/datadog-api-client-ruby/pull/776
### Deprecated
* [monitors] Deprecate `locked` property and clarify documentation for `restricted_roles` by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/797

## New Contributors
* @juan-fernandez made their first contribution in https://github.com/DataDog/datadog-api-client-ruby/pull/789

**Full Changelog**: https://github.com/DataDog/datadog-api-client-ruby/compare/v1.7.0...v1.8.0

## 1.7.0 / 2022-02-18

### Fixed
* Add missing type to `CloudWorkloadSecurityAgentRuleAttributes` by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/743
* Add missing type to enum by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/746
### Added
* Add organization metadata to additional Usage API responses by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/712
* Add support for formula and function in monitors by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/719
* Add endpoint for managing SAML AuthN mappings by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/716
* [Synthetics] Add `isCritical` to browser test steps by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/727
* Add metrics bulk-config endpoint by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/722
* Add support for "estimated usage attribution" by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/741
* Add org metadata for all hourly usage endpoints by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/745
### Changed
* Add synthetics test result failure field by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/713
* Fix funnel steps definition by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/734
* Extract incident meta object by @api-clients-generation-pipeline in https://github.com/DataDog/datadog-api-client-ruby/pull/739


**Full Changelog**: https://github.com/DataDog/datadog-api-client-ruby/compare/v1.6.0...v1.7.0

## 1.6.0 / 2022-01-25

* [Added] Add `filter[deleted]` parameter for searching recently deleted dashboards. See [#693](https://github.com/DataDog/datadog-api-client-ruby/pull/693).
* [Added] Add support for authentication and proxy options in Synthetics. See [#656](https://github.com/DataDog/datadog-api-client-ruby/pull/656).
* [Added] Support formulas and functions in Treemap Widget. See [#688](https://github.com/DataDog/datadog-api-client-ruby/pull/688).
* [Added] Add Cloud Workload Security Agent Rules API. See [#677](https://github.com/DataDog/datadog-api-client-ruby/pull/677).
* [Added] Add `offset` and `limit` parameters to usage listing endpoint. See [#680](https://github.com/DataDog/datadog-api-client-ruby/pull/680).
* [Added] Add monthly usage attribution API spec. See [#668](https://github.com/DataDog/datadog-api-client-ruby/pull/668).
* [Added] Add missing hosts metadata fields. See [#661](https://github.com/DataDog/datadog-api-client-ruby/pull/661).
* [Added] Add `replay_session_count ` and update documentation for `rum_session_count`. See [#679](https://github.com/DataDog/datadog-api-client-ruby/pull/679).
* [Added] Add retry options for a step in Synthetics multistep test. See [#671](https://github.com/DataDog/datadog-api-client-ruby/pull/671).
* [Added] Document `author_name` in dashboard response. See [#669](https://github.com/DataDog/datadog-api-client-ruby/pull/669).
* [Added] Add organization metadata for RUM sessions usage and expose `rum_browser_and_mobile_session_count`. See [#662](https://github.com/DataDog/datadog-api-client-ruby/pull/662).
* [Added] Add endpoint to retrieve hourly usage attribution. See [#640](https://github.com/DataDog/datadog-api-client-ruby/pull/640).
* [Added] Add support for scoped application keys. See [#619](https://github.com/DataDog/datadog-api-client-ruby/pull/619).
* [Added] Add endpoint for cloning roles. See [#648](https://github.com/DataDog/datadog-api-client-ruby/pull/648).
* [Added] Add organization metadata for audit logs, CWS, CSPM, DBM. See [#652](https://github.com/DataDog/datadog-api-client-ruby/pull/652).
* [Added] Add `ci-pipelines alert` to monitors enum. See [#647](https://github.com/DataDog/datadog-api-client-ruby/pull/647).
* [Added] Add support for sunburst widget in dashboard. See [#651](https://github.com/DataDog/datadog-api-client-ruby/pull/651).
* [Fixed] Clarify required fields for `SyntheticsAPIStep`, `SyntheticsAPITest`, and `SyntheticsBrowserTest`. See [#573](https://github.com/DataDog/datadog-api-client-ruby/pull/573).
* [Fixed] Fixes to Cloud Workload Security API. See [#691](https://github.com/DataDog/datadog-api-client-ruby/pull/691).
* [Fixed] Make downtime weekdays nullable. See [#673](https://github.com/DataDog/datadog-api-client-ruby/pull/673).
* [Fixed] Fix a typo in an incident field attribute description. See [#629](https://github.com/DataDog/datadog-api-client-ruby/pull/629).
* [Fixed] Fix `SecurityMonitoringSignal.attributes.tags` type. See [#632](https://github.com/DataDog/datadog-api-client-ruby/pull/632).
* [Changed] Add CSPM usage fields and change properties to nullable doubles. See [#700](https://github.com/DataDog/datadog-api-client-ruby/pull/700).
* [Changed] Remove read only fields in `EventCreateRequest`. See [#689](https://github.com/DataDog/datadog-api-client-ruby/pull/689).
* [Changed] Change pagination arguments for querying usage attribution. See [#667](https://github.com/DataDog/datadog-api-client-ruby/pull/667).
* [Deprecated] Remove session counts from RUM units response. See [#643](https://github.com/DataDog/datadog-api-client-ruby/pull/643).
* [Removed] Remove deprecated AgentRule field in Security Rules API for CWS. See [#660](https://github.com/DataDog/datadog-api-client-ruby/pull/660).

## 1.5.0 / 2021-12-09

* [Added] Add Limit Note for Hourly Requests. See [#614](https://github.com/DataDog/datadog-api-client-ruby/pull/614).
* [Added] Expose estimated logs usage in Usage Attribution API. See [#615](https://github.com/DataDog/datadog-api-client-ruby/pull/615).
* [Added] Add endpoint to get corrections applied to an SLO. See [#604](https://github.com/DataDog/datadog-api-client-ruby/pull/604).
* [Added] Expose `public_id` and `org_name` in Usage API response. See [#607](https://github.com/DataDog/datadog-api-client-ruby/pull/607).
* [Added] Document query in `MonitorSearchResult`. See [#605](https://github.com/DataDog/datadog-api-client-ruby/pull/605).
* [Added] Add 429 error responses. See [#585](https://github.com/DataDog/datadog-api-client-ruby/pull/585).
* [Added] Add support for profiled Fargate tasks in Usage API. See [#576](https://github.com/DataDog/datadog-api-client-ruby/pull/576).
* [Added] Add support for `websocket` synthetics tests. See [#580](https://github.com/DataDog/datadog-api-client-ruby/pull/580).
* [Added] [Synthetics] Add support for UDP API tests. See [#569](https://github.com/DataDog/datadog-api-client-ruby/pull/569).
* [Added] Add trigger synthetics tests endpoint. See [#546](https://github.com/DataDog/datadog-api-client-ruby/pull/546).
* [Added] Add RUM Units to usage metering API. See [#565](https://github.com/DataDog/datadog-api-client-ruby/pull/565).
* [Added] [dashboards formulas and functions] Add formulas and functions support to change widget. See [#478](https://github.com/DataDog/datadog-api-client-ruby/pull/478).
* [Added] Add support for Azure `automute` option. See [#551](https://github.com/DataDog/datadog-api-client-ruby/pull/551).
* [Added] Add v2 intake endpoint. See [#545](https://github.com/DataDog/datadog-api-client-ruby/pull/545).
* [Added] Add support for RRULE fields in SLO corrections. See [#507](https://github.com/DataDog/datadog-api-client-ruby/pull/507).
* [Added] Add aggregations attribute to v2 metric tag configuration. See [#485](https://github.com/DataDog/datadog-api-client-ruby/pull/485).
* [Added] Add `apm_stats_query` property to `DistributionWidgetRequest`. See [#535](https://github.com/DataDog/datadog-api-client-ruby/pull/535).
* [Fixed] Be more resilient to plain text errors. See [#611](https://github.com/DataDog/datadog-api-client-ruby/pull/611).
* [Fixed] Fix monitor `timeout_h` example and limits. See [#599](https://github.com/DataDog/datadog-api-client-ruby/pull/599).
* [Fixed] Remove event title length constraint. See [#593](https://github.com/DataDog/datadog-api-client-ruby/pull/593).
* [Fixed] Mark `batch_id` in Synthetics Trigger CI response as nullable. See [#587](https://github.com/DataDog/datadog-api-client-ruby/pull/587).
* [Fixed] SLO Correction attributes `rrule` and `duration` can be nullable. See [#571](https://github.com/DataDog/datadog-api-client-ruby/pull/571).
* [Fixed] Change `UsageNetworkFlowsHour.indexed_event_count` to match actual API. See [#568](https://github.com/DataDog/datadog-api-client-ruby/pull/568).
* [Fixed] Fix type for `ratio_in_month` in usage metering. See [#559](https://github.com/DataDog/datadog-api-client-ruby/pull/559).
* [Fixed] Use plural form for dbm hosts usage properties. See [#518](https://github.com/DataDog/datadog-api-client-ruby/pull/518).
* [Changed] [Synthetics] Fix required target in assertions and type in step results. See [#572](https://github.com/DataDog/datadog-api-client-ruby/pull/572).
* [Changed] Update Synthetics CI test metadata. See [#515](https://github.com/DataDog/datadog-api-client-ruby/pull/515).
* [Deprecated] Update property descriptions for Dashboard RBAC release. See [#544](https://github.com/DataDog/datadog-api-client-ruby/pull/544).

## 1.4.0 / 2021-10-18

* [Added] Add `metrics_collection_enabled`, `cspm_resource_collection_enabled ` and `resource_collection_enabled` to AWS integration request. See [#524](https://github.com/DataDog/datadog-api-client-ruby/pull/524).
* [Added] Add SDS to usage metering endpoint. See [#527](https://github.com/DataDog/datadog-api-client-ruby/pull/527).
* [Added] [Synthetics] Add endpoint to get details of a batch. See [#477](https://github.com/DataDog/datadog-api-client-ruby/pull/477).
* [Added] Add `type` and `is_template` properties to notebooks. See [#522](https://github.com/DataDog/datadog-api-client-ruby/pull/522).
* [Added] Add `renotify_occurrences` and `renotify_statuses` monitor options. See [#520](https://github.com/DataDog/datadog-api-client-ruby/pull/520).
* [Added] Add `servername` property to SSL Synthetics tests request. See [#510](https://github.com/DataDog/datadog-api-client-ruby/pull/510).
* [Added] Document encoding in metrics intake. See [#511](https://github.com/DataDog/datadog-api-client-ruby/pull/511).
* [Added] Add support for formulas and functions in the Scatterplot Widget for dashboards. See [#495](https://github.com/DataDog/datadog-api-client-ruby/pull/495).
* [Added] Add support for gzip and deflate encoding. See [#500](https://github.com/DataDog/datadog-api-client-ruby/pull/500).
* [Added] Add information about creator to Synthetics tests details. See [#503](https://github.com/DataDog/datadog-api-client-ruby/pull/503).
* [Added] Add support for funnel widget in dashboards. See [#497](https://github.com/DataDog/datadog-api-client-ruby/pull/497).
* [Added] Add formula and function APM resource stats query definition for dashboards. See [#489](https://github.com/DataDog/datadog-api-client-ruby/pull/489).
* [Added] ApmDependencyStatsQuery for formulas and functions dashboard widgets. See [#488](https://github.com/DataDog/datadog-api-client-ruby/pull/488).
* [Fixed] Make monitor properties `priority` and `restricted_roles` nullable. See [#532](https://github.com/DataDog/datadog-api-client-ruby/pull/532).
* [Fixed] Remove event title length constraint. See [#505](https://github.com/DataDog/datadog-api-client-ruby/pull/505).
* [Fixed] Allow nullable date in notebook cells. See [#514](https://github.com/DataDog/datadog-api-client-ruby/pull/514).
* [Fixed] `IncidentFieldAttributesMultipleValue` can be nullable. See [#509](https://github.com/DataDog/datadog-api-client-ruby/pull/509).
* [Fixed] Fix incidents schemas. See [#508](https://github.com/DataDog/datadog-api-client-ruby/pull/508).
* [Fixed] Make sure that OpenAPI definition are valid with real server responses. See [#502](https://github.com/DataDog/datadog-api-client-ruby/pull/502).
* [Fixed] Fix typo in usage attribution field names for profiled containers. See [#504](https://github.com/DataDog/datadog-api-client-ruby/pull/504).
* [Fixed] [dashboards] Make the name property required for APM Dependency Stat Query. See [#494](https://github.com/DataDog/datadog-api-client-ruby/pull/494).
* [Fixed] Mark SLO Correction Type as required. See [#479](https://github.com/DataDog/datadog-api-client-ruby/pull/479).
* [Changed] Enable compression in responses. See [#519](https://github.com/DataDog/datadog-api-client-ruby/pull/519).
* [Changed] Use AVG aggregation function for DBM queries. See [#499](https://github.com/DataDog/datadog-api-client-ruby/pull/499).

## 1.3.0 / 2021-09-13

* [Added] Add `follow_redirects` options to test request in Synthetics. See [#481](https://github.com/DataDog/datadog-api-client-ruby/pull/481).
* [Added] Added `available_values` property to template variables schema. See [#476](https://github.com/DataDog/datadog-api-client-ruby/pull/476).
* [Added] Add config variables to Synthetics browser test config. See [#475](https://github.com/DataDog/datadog-api-client-ruby/pull/475).
* [Added] Add DBM usage endpoint. See [#459](https://github.com/DataDog/datadog-api-client-ruby/pull/459).
* [Added] Add `audit alert` monitor type. See [#471](https://github.com/DataDog/datadog-api-client-ruby/pull/471).
* [Added] Add `batch_id` to the synthetics trigger endpoint response. See [#468](https://github.com/DataDog/datadog-api-client-ruby/pull/468).
* [Added] Adding support for security monitoring rule `type` property. See [#457](https://github.com/DataDog/datadog-api-client-ruby/pull/457).
* [Added] Improve resiliency of Ruby SDK when deserializing enums/oneOfs. See [#460](https://github.com/DataDog/datadog-api-client-ruby/pull/460).
* [Added] Add events data source to Dashboard widgets. See [#458](https://github.com/DataDog/datadog-api-client-ruby/pull/458).
* [Added] Add restricted roles for Synthetics global variables. See [#463](https://github.com/DataDog/datadog-api-client-ruby/pull/463).
* [Added] Webhooks integration SDK. See [#462](https://github.com/DataDog/datadog-api-client-ruby/pull/462).
* [Added] Add missing synthetics variable parser type `x_path`. See [#461](https://github.com/DataDog/datadog-api-client-ruby/pull/461).
* [Added] Add `audit_stream` to `ListStreamSource`. See [#448](https://github.com/DataDog/datadog-api-client-ruby/pull/448).
* [Added] Add percentile to dashboard `WidgetAggregator` schema. See [#444](https://github.com/DataDog/datadog-api-client-ruby/pull/444).
* [Added] Add `id_str` property to Event response. See [#451](https://github.com/DataDog/datadog-api-client-ruby/pull/451).
* [Added] Add edge to Synthetics devices. See [#454](https://github.com/DataDog/datadog-api-client-ruby/pull/454).
* [Added] Add endpoints to manage Service Accounts v2. See [#434](https://github.com/DataDog/datadog-api-client-ruby/pull/434).
* [Added] Add `new_group_delay` and deprecate `new_host_delay` monitor properties. See [#447](https://github.com/DataDog/datadog-api-client-ruby/pull/447).
* [Added] Add `include_descendants` param to usage attribution API. See [#453](https://github.com/DataDog/datadog-api-client-ruby/pull/453).
* [Added] Add support for list widget in dashboards. See [#418](https://github.com/DataDog/datadog-api-client-ruby/pull/418).
* [Added] Extend dashboards table widget requests to support formulas and functions. See [#438](https://github.com/DataDog/datadog-api-client-ruby/pull/438).
* [Added] Add CSPM to usage attribution. See [#429](https://github.com/DataDog/datadog-api-client-ruby/pull/429).
* [Added] Add support for dashboard bulk delete, restore endpoints. See [#415](https://github.com/DataDog/datadog-api-client-ruby/pull/415).
* [Added] Add support for audit logs data source in dashboards. See [#432](https://github.com/DataDog/datadog-api-client-ruby/pull/432).
* [Fixed] Fix SLO history error response type for overall errors. See [#480](https://github.com/DataDog/datadog-api-client-ruby/pull/480).
* [Fixed] Make SLO history metadata unit nullable. See [#467](https://github.com/DataDog/datadog-api-client-ruby/pull/467).
* [Fixed] Minor fixes of the incident schema. See [#464](https://github.com/DataDog/datadog-api-client-ruby/pull/464).
* [Fixed] Fix serialization of query metrics response containing nullable points. See [#427](https://github.com/DataDog/datadog-api-client-ruby/pull/427).
* [Changed] Remove metadata from required list for metric SLO history endpoint. See [#487](https://github.com/DataDog/datadog-api-client-ruby/pull/487).
* [Changed] Fix SLO history schema for groups and monitors fields. See [#484](https://github.com/DataDog/datadog-api-client-ruby/pull/484).

## 1.2.0 / 2021-07-15

* [Added] Add `allow_insecure` option for multistep steps in Synthetics. See [#426](https://github.com/DataDog/datadog-api-client-ruby/pull/426).
* [Added] Add support for ` GET /api/v2/application_keys/{app_key_id}`. See [#416](https://github.com/DataDog/datadog-api-client-ruby/pull/416).
* [Added] Add `meta` property with pagination info to SLOCorrectionList endpoint response. See [#414](https://github.com/DataDog/datadog-api-client-ruby/pull/414).
* [Added] Add support for `treemap` widget. See [#409](https://github.com/DataDog/datadog-api-client-ruby/pull/409).
* [Added] Add missing properties `query_index` and `tag_set` to `MetricsQueryMetadata`. See [#385](https://github.com/DataDog/datadog-api-client-ruby/pull/385).
* [Added] Add missing fields `hasExtendedTitle`, `type`, `version` and `updateAuthorId` for Security Monitoring Rule endpoints. See [#398](https://github.com/DataDog/datadog-api-client-ruby/pull/398).
* [Added] Dashboard RBAC role support. See [#395](https://github.com/DataDog/datadog-api-client-ruby/pull/395).
* [Added] Add missing fields in usage billable summary keys. See [#393](https://github.com/DataDog/datadog-api-client-ruby/pull/393).
* [Added] [Synthetics] Add monitor name and priority options. See [#388](https://github.com/DataDog/datadog-api-client-ruby/pull/388).
* [Fixed] Fix `status` property name for browser error status in Synthetics. See [#428](https://github.com/DataDog/datadog-api-client-ruby/pull/428).
* [Fixed] Remove US only constraint for AWS tag filtering. See [#405](https://github.com/DataDog/datadog-api-client-ruby/pull/405).
* [Fixed] Add BDD tests to synthetics. See [#404](https://github.com/DataDog/datadog-api-client-ruby/pull/404).
* [Fixed] Handle null in query metrics unit. See [#401](https://github.com/DataDog/datadog-api-client-ruby/pull/401).
* [Changed] Add separate schema for deleting AWS account. See [#425](https://github.com/DataDog/datadog-api-client-ruby/pull/425).
* [Changed] Specify format of `report_id` parameter. See [#422](https://github.com/DataDog/datadog-api-client-ruby/pull/422).
* [Changed] Remove Synthetics tick interval enum. See [#403](https://github.com/DataDog/datadog-api-client-ruby/pull/403).
* [Removed] Remove deprecated endpoints `/api/v1/usage/traces` and `/api/v1/usage/tracing-without-limits`. See [#430](https://github.com/DataDog/datadog-api-client-ruby/pull/430).

## 1.1.0 / 2021-06-08

* [Added] Add CWS to usage metering endpoint. See [#376](https://github.com/DataDog/datadog-api-client-ruby/pull/376).
* [Added] Add endpoint to list Synthetics global variables. See [#377](https://github.com/DataDog/datadog-api-client-ruby/pull/377).
* [Added] Add monitors search endpoint. See [#373](https://github.com/DataDog/datadog-api-client-ruby/pull/373).
* [Added] Add `tag_config_source` to usage attribution response. See [#368](https://github.com/DataDog/datadog-api-client-ruby/pull/368).
* [Added] Add endpoints to configure Security Filters. See [#359](https://github.com/DataDog/datadog-api-client-ruby/pull/359).
* [Added] Add `active_child` nested downtime object to `Downtime` component for downtime APIs. See [#354](https://github.com/DataDog/datadog-api-client-ruby/pull/354).
* [Added] Add `override_label` and `is_hidden` attribute for `WidgetCustomLink`. See [#358](https://github.com/DataDog/datadog-api-client-ruby/pull/358).
* [Added] Add audit logs to usage endpoints. See [#384](https://github.com/DataDog/datadog-api-client-ruby/pull/384).
* [Fixed] Fix type of day/month response attribute in custom metrics usage. See [#387](https://github.com/DataDog/datadog-api-client-ruby/pull/387).
* [Fixed] Make `assertions` field optional for multistep synthetics tests, and add `global` config variable type. See [#375](https://github.com/DataDog/datadog-api-client-ruby/pull/375).
* [Fixed] Properly mark monitor required fields. See [#366](https://github.com/DataDog/datadog-api-client-ruby/pull/366).
* [Fixed] Rename `incident_integration_metadata` to `incident_integrations` to match API. See [#362](https://github.com/DataDog/datadog-api-client-ruby/pull/362).
* [Fixed] Properly mark several synthetics attributes as read only. See [#357](https://github.com/DataDog/datadog-api-client-ruby/pull/357).
* [Fixed] Fix paging attributes of usage attribution endpoints. See [#355](https://github.com/DataDog/datadog-api-client-ruby/pull/355).
* [Changed] Rename `compliance` to `CSPM` in usage endpoint. See [#384](https://github.com/DataDog/datadog-api-client-ruby/pull/384).

## 1.0.0 / 2021-05-12

* [Added] Notebooks Public API Documentation. See [#351](https://github.com/DataDog/datadog-api-client-ruby/pull/351).
* [Added] Add `logs_by_retention` usage property and `GetUsageLogsByRetention` endpoint. See [#345](https://github.com/DataDog/datadog-api-client-ruby/pull/345).
* [Added] Add anomaly detection method to `SecurityMonitoringRuleDetectionMethod` enum. See [#344](https://github.com/DataDog/datadog-api-client-ruby/pull/344).
* [Added] Add `with_configured_alert_ids` parameter to get a SLO details endpoint. See [#341](https://github.com/DataDog/datadog-api-client-ruby/pull/341).
* [Added] Add `setCookie`, `dnsServerPort`,  `allowFailure ` and `isCritical` fields for Synthetics tests. See [#338](https://github.com/DataDog/datadog-api-client-ruby/pull/338).
* [Added] Add `metadata` property with pagination info to `SLOList` endpoint response. See [#334](https://github.com/DataDog/datadog-api-client-ruby/pull/334).
* [Added] Add new properties to group widget, note widget and image widget. See [#331](https://github.com/DataDog/datadog-api-client-ruby/pull/331).
* [Added] Add support for a `rate` metric type in manage metric tags v2 endpoint. See [#329](https://github.com/DataDog/datadog-api-client-ruby/pull/329).
* [Added] Add support for ICMP Synthetics tests. See [#326](https://github.com/DataDog/datadog-api-client-ruby/pull/326).
* [Added] Add vSphere usage information. See [#323](https://github.com/DataDog/datadog-api-client-ruby/pull/323).
* [Added] Mark metric volumes and ingested tags endpoints as stable. See [#318](https://github.com/DataDog/datadog-api-client-ruby/pull/318).
* [Added] Add `filter[shared]` query parameter for searching dashboards. See [#310](https://github.com/DataDog/datadog-api-client-ruby/pull/310).
* [Added] Add profiling product fields in usage metering endpoint. See [#309](https://github.com/DataDog/datadog-api-client-ruby/pull/309).
* [Added] Add `title` and `background_color` properties to dashboard group widget. See [#308](https://github.com/DataDog/datadog-api-client-ruby/pull/308).
* [Added] Add `marker`, `xaxis` and `yaxis` properties on distribution widgets. See [#322](https://github.com/DataDog/datadog-api-client-ruby/pull/322).
* [Fixed] Remove default value of `is_column_break` layout property of dashboard. See [#350](https://github.com/DataDog/datadog-api-client-ruby/pull/350).
* [Changed] Enumerate accepted values for fields parameter in usage attribution requests. See [#348](https://github.com/DataDog/datadog-api-client-ruby/pull/348).
* [Changed] Add frequency and remove request as required field from synthetics test. See [#346](https://github.com/DataDog/datadog-api-client-ruby/pull/346).
* [Deprecated] Deprecate `legend_size` and `show_legend` properties on distribution widgets. See [#322](https://github.com/DataDog/datadog-api-client-ruby/pull/322).
* [Removed] Remove deprecated Synthetics methods `CreateTest` and `UpdateTest`. See [#324](https://github.com/DataDog/datadog-api-client-ruby/pull/324).

## v1.0.0.beta.3 / 2021-04-15

* [Added] Add `reflow_type` property to dashboard object. See [#294](https://github.com/DataDog/datadog-api-client-ruby/pull/294).
* [Added] Add security track and formulas and functions support for geomap dashboard widget. See [#292](https://github.com/DataDog/datadog-api-client-ruby/pull/292).
* [Added] Generate intake endpoints. See [#289](https://github.com/DataDog/datadog-api-client-ruby/pull/289).
* [Added] Add endpoint for listing all downtimes for the specified monitor. See [#282](https://github.com/DataDog/datadog-api-client-ruby/pull/282).
* [Added] Add `modified_at` attribute to user response v2 schema. See [#273](https://github.com/DataDog/datadog-api-client-ruby/pull/273).
* [Added] Add default environment loading in clients. See [#271](https://github.com/DataDog/datadog-api-client-ruby/pull/271).
* [Added] Add `passed`, `noSavingResponseBody`, `noScreenshot`, and `disableCors` fields to Synthetics. See [#270](https://github.com/DataDog/datadog-api-client-ruby/pull/270).
* [Added] Expose user-friendly `api_key=`/`application_key=` setters for authentication. See [#266](https://github.com/DataDog/datadog-api-client-ruby/pull/266).
* [Added] Add compliance usage endpoint and compliance host statistics. See [#265](https://github.com/DataDog/datadog-api-client-ruby/pull/265).
* [Added] Add tag filter options for `/api/v{1,2}/metrics`. See [#264](https://github.com/DataDog/datadog-api-client-ruby/pull/264).
* [Added] Add usage fields for Heroku and OpenTelemetry. See [#261](https://github.com/DataDog/datadog-api-client-ruby/pull/261).
* [Added] Add `global_time_target` field to SLO widget. See [#259](https://github.com/DataDog/datadog-api-client-ruby/pull/259).
* [Added] Add method to export an API test in Synthetics. See [#258](https://github.com/DataDog/datadog-api-client-ruby/pull/258).
* [Added] Add metadata to usage top average metrics response. See [#257](https://github.com/DataDog/datadog-api-client-ruby/pull/257).
* [Added] Add median as valid aggregator for formulas and functions. See [#252](https://github.com/DataDog/datadog-api-client-ruby/pull/252).
* [Added] Add legend_layout and legend_columns to timeseries widget definition [VIZZ-1211]. See [#247](https://github.com/DataDog/datadog-api-client-ruby/pull/247).
* [Added] Update the spec for GetSLOHistory. See [#246](https://github.com/DataDog/datadog-api-client-ruby/pull/246).
* [Added] Add support for multistep tests in Synthetics. See [#239](https://github.com/DataDog/datadog-api-client-ruby/pull/239).
* [Added] [Synthetics] Add core web vitals to browser results. See [#234](https://github.com/DataDog/datadog-api-client-ruby/pull/234).
* [Added] Add v2 metric tags and metric volumes endpoints. See [#233](https://github.com/DataDog/datadog-api-client-ruby/pull/233).
* [Added] Add new endpoints for browser API tests in Synthetics. See [#230](https://github.com/DataDog/datadog-api-client-ruby/pull/230).
* [Added] add groupby_simple_monitor option to monitor spec. See [#229](https://github.com/DataDog/datadog-api-client-ruby/pull/229).
* [Added] [dashboards formula & function] Allow formula and functions in query value requests. See [#228](https://github.com/DataDog/datadog-api-client-ruby/pull/228).
* [Added] [dashboards formula & function] Allow formula and functions in toplist requests. See [#226](https://github.com/DataDog/datadog-api-client-ruby/pull/226).
* [Added] Generate slack resource for clients. See [#218](https://github.com/DataDog/datadog-api-client-ruby/pull/218).
* [Added] Add detectionMethod and newValueOptions fields to security monitoring rules. See [#217](https://github.com/DataDog/datadog-api-client-ruby/pull/217).
* [Added] Expose "event-v2 alert" monitor type. See [#216](https://github.com/DataDog/datadog-api-client-ruby/pull/216).
* [Added] Add new US3 region. See [#215](https://github.com/DataDog/datadog-api-client-ruby/pull/215).
* [Added] Add org_name field to usage attribution response. See [#214](https://github.com/DataDog/datadog-api-client-ruby/pull/214).
* [Added] Add profile_metrics_query properties to dashboard widget requests. See [#211](https://github.com/DataDog/datadog-api-client-ruby/pull/211).
* [Added] Add geomap widget to dashboards v1. See [#207](https://github.com/DataDog/datadog-api-client-ruby/pull/207).
* [Added] Add v2 API for metric tag configuration. See [#206](https://github.com/DataDog/datadog-api-client-ruby/pull/206).
* [Added] Add Lambda invocations usage to response. See [#205](https://github.com/DataDog/datadog-api-client-ruby/pull/205).
* [Added] Remove unstable flag for logs apis. See [#199](https://github.com/DataDog/datadog-api-client-ruby/pull/199).
* [Added] [monitor] Add restricted roles to update. See [#187](https://github.com/DataDog/datadog-api-client-ruby/pull/187).
* [Added] Add endpoint for IoT billing usage. See [#184](https://github.com/DataDog/datadog-api-client-ruby/pull/184).
* [Added] Add query parameters for SLO search endpoint. See [#182](https://github.com/DataDog/datadog-api-client-ruby/pull/182).
* [Added] Add fields for formula and function query definition and widget formulas. See [#179](https://github.com/DataDog/datadog-api-client-ruby/pull/179).
* [Added] Add global_time to time_window slo widget. See [#177](https://github.com/DataDog/datadog-api-client-ruby/pull/177).
* [Added] Update required fields in create and update requests . See [#171](https://github.com/DataDog/datadog-api-client-ruby/pull/171).
* [Added] Add docs for log index creation (POST). See [#168](https://github.com/DataDog/datadog-api-client-ruby/pull/168).
* [Fixed] Browser Test message required. See [#254](https://github.com/DataDog/datadog-api-client-ruby/pull/254).
* [Fixed] rule: all nested objects in arrays must be defined on top-level. See [#208](https://github.com/DataDog/datadog-api-client-ruby/pull/208).
* [Fixed] Add support for DD_SITE in examples. See [#202](https://github.com/DataDog/datadog-api-client-ruby/pull/202).
* [Fixed] [dashboards] Change analyzed_spans -> spans. See [#201](https://github.com/DataDog/datadog-api-client-ruby/pull/201).
* [Fixed] Fix AWS tag filter delete request. See [#197](https://github.com/DataDog/datadog-api-client-ruby/pull/197).
* [Fixed] [dashboards] Remove unnecessary field from TimeSeriesFormulaAndFunctionEventQuery. See [#196](https://github.com/DataDog/datadog-api-client-ruby/pull/196).
* [Fixed] Fix unit format in SLO history response. See [#191](https://github.com/DataDog/datadog-api-client-ruby/pull/191).
* [Fixed] [formulas and functions ] Change group_by from object -> list of objects. See [#190](https://github.com/DataDog/datadog-api-client-ruby/pull/190).
* [Fixed] [monitor] Fix location of restricted roles.. See [#185](https://github.com/DataDog/datadog-api-client-ruby/pull/185).
* [Fixed] Fix paging parameter names for logs aggregate queries. See [#181](https://github.com/DataDog/datadog-api-client-ruby/pull/181).
* [Fixed] Add additionalProperties: false to synthetics target field. See [#165](https://github.com/DataDog/datadog-api-client-ruby/pull/165).
* [Changed] Return correct object in `GetBrowserTest` endpoint. See [#281](https://github.com/DataDog/datadog-api-client-ruby/pull/281).
* [Changed] Add agent rules in security monitoring rules queries. See [#260](https://github.com/DataDog/datadog-api-client-ruby/pull/260).
* [Changed] Use strings as keys to configure server variables. See [#244](https://github.com/DataDog/datadog-api-client-ruby/pull/244).
* [Changed] [formulas and functions] Make query name required. See [#237](https://github.com/DataDog/datadog-api-client-ruby/pull/237).
* [Changed] [dashboards formula and functions] Rename objects for formula and functions to be more generic. See [#220](https://github.com/DataDog/datadog-api-client-ruby/pull/220).
* [Changed] Fix some integer/number formats in Logs and Synthetics endpoints. See [#166](https://github.com/DataDog/datadog-api-client-ruby/pull/166).

## 1.0.0.beta.2 / 2021-01-14

* [Added] Add SLO Corrections endpoint. See [#161](https://github.com/DataDog/datadog-api-client-ruby/pull/161).
* [Added] Add new live and rehydrated logs breakdowns for Usage API. See [#159](https://github.com/DataDog/datadog-api-client-ruby/pull/159).
* [Added] Add support for Synthetics variables from test. See [#150](https://github.com/DataDog/datadog-api-client-ruby/pull/150).
* [Added] Add filters to rule endpoints in security monitoring API. See [#145](https://github.com/DataDog/datadog-api-client-ruby/pull/145).
* [Added] Add Azure app services fields to Usage API. See [#144](https://github.com/DataDog/datadog-api-client-ruby/pull/144).
* [Added] Add mobile RUM OS types usage fields. See [#143](https://github.com/DataDog/datadog-api-client-ruby/pull/143).
* [Added] Add config variables for synthetics API tests. See [#142](https://github.com/DataDog/datadog-api-client-ruby/pull/142).
* [Added] Add endpoints for the public API of Logs2Metrics. See [#140](https://github.com/DataDog/datadog-api-client-ruby/pull/140).
* [Added] Add endpoints for API Keys v2. See [#137](https://github.com/DataDog/datadog-api-client-ruby/pull/137).
* [Added] Add javascript value to synthetics browser variable types. See [#134](https://github.com/DataDog/datadog-api-client-ruby/pull/134).
* [Added] Add synthetics assertion operator. See [#121](https://github.com/DataDog/datadog-api-client-ruby/pull/121).
* [Fixed] Require version.rb in v1 and v2 submodule to allow individual import. See [#133](https://github.com/DataDog/datadog-api-client-ruby/pull/133).
* [Changed] Extract enum to specific schema in incidents endpoint. See [#158](https://github.com/DataDog/datadog-api-client-ruby/pull/158).
* [Changed] Extract key sorting enum to a specific schema in key management endpoints. See [#154](https://github.com/DataDog/datadog-api-client-ruby/pull/154).
* [Changed] Rename `list_sl_os` to `list_slos`. See [#151](https://github.com/DataDog/datadog-api-client-ruby/pull/151).
* [Removed] Remove Synthetic resources property. See [#138](https://github.com/DataDog/datadog-api-client-ruby/pull/138).

## 1.0.0-beta.1 / 2020-12-09

* [Added] First beta release of the Ruby datadog-api-client library
