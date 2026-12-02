// Generated FFI declarations by scripts/gen-agent.mjs for AgentTesting. Do not edit.

///|
#module("@yielded/agent-testing/code-executor-conformance")
extern "js" fn ffi_code_executor_conformance_cases(
  options : CodeExecutorConformanceOptions,
) -> @ffi.Js = "codeExecutorConformanceCases"

///|
extern "js" fn ffi_code_executor_substitute_in_process_code_executor_layer() -> @ffi.Js =
  #| () => import("@yielded/agent-testing/code-executor-substitute").then((m) => m.inProcessCodeExecutorLayer)

///|
extern "js" fn ffi_svc_document_library_fetch(
  self_ : DocumentLibrary,
  query : DocumentQuery,
) -> @ffi.Js =
  #| (self_, query) => self_.fetch(query)

///|
extern "js" fn ffi_docs_researcher_doc_content_toolkit_layer() -> @ffi.Js =
  #| () => import("@yielded/agent-testing/docs-researcher").then((m) => m.docContentToolkitLayer)

///|
#module("@yielded/agent-testing/docs-researcher")
extern "js" fn ffi_docs_researcher_research_document_lookup(
  query : DocumentQuery,
) -> @ffi.Js = "researchDocumentLookup"

///|
#module("@yielded/agent-testing/docs-researcher")
extern "js" fn ffi_docs_researcher_research_document_for(
  document_id : String,
) -> ResearchDocument = "researchDocumentFor"

///|
#module("@yielded/agent-testing/docs-researcher")
extern "js" fn ffi_docs_researcher_document_body_phrase(
  document_id : String,
) -> String = "documentBodyPhrase"

///|
#module("@yielded/agent-testing/docs-researcher")
extern "js" fn ffi_docs_researcher_document_summary_for(
  document_id : String,
) -> DocumentSummary = "documentSummaryFor"

///|
#module("@yielded/agent-testing/docs-researcher")
extern "js" fn ffi_docs_researcher_encoded_document_summary(
  document_id : String,
) -> String = "encodedDocumentSummary"

///|
extern "js" fn ffi_opts_docs_researcher_failure(tag : @ffi.Js) -> @ffi.Js =
  #| (_tag) => {
  #|   const _o = {};
  #|   if (_tag !== undefined) _o["_tag"] = _tag;
  #|   return _o;
  #| }

///|
#module("@yielded/agent-testing/docs-researcher")
extern "js" fn ffi_docs_researcher_map_summary_child_failure(
  failure : @ffi.Js,
) -> @ffi.Js = "mapSummaryChildFailure"

///|
#module("@yielded/agent-testing/docs-researcher")
extern "js" fn ffi_docs_researcher_docs_summary_handlers_layer(
  child_binding : RuntimeBinding,
) -> @ffi.Js = "docsSummaryHandlersLayer"

///|
#module("@yielded/agent-testing/docs-researcher")
extern "js" fn ffi_docs_researcher_expected_research_digest(
  document_ids : @ffi.Js,
) -> ResearchDigest = "expectedResearchDigest"

///|
#module("@yielded/agent-testing/docs-researcher")
extern "js" fn ffi_docs_researcher_submit_options(
  thread_id : String,
  idempotency_key : String,
) -> DurableSubmitOptions = "docsResearcherSubmitOptions"

///|
#module("@yielded/agent-testing/docs-researcher")
extern "js" fn ffi_docs_researcher_summarize_call_id(
  document_id : String,
) -> String = "summarizeCallId"

///|
#module("@yielded/agent-testing/docs-researcher")
extern "js" fn ffi_docs_researcher_fetch_call_id(
  document_id : String,
) -> String = "fetchCallId"

///|
extern "js" fn ffi_opts_docs_researcher_options(
  document_ids : @ffi.Js,
) -> @ffi.Js =
  #| (documentIds) => {
  #|   const _o = {};
  #|   if (documentIds !== undefined) _o["documentIds"] = documentIds;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("@yielded/agent-testing/docs-researcher")
extern "js" fn ffi_docs_researcher_make_docs_researcher_harness(
  options : @ffi.Js,
) -> @ffi.Js = "makeDocsResearcherHarness"

///|
#module("@yielded/agent-testing/docs-researcher")
extern "js" fn ffi_docs_researcher_redacted_document_preview(
  document_id : String,
) -> @ffi.Js = "redactedDocumentPreview"

///|
extern "js" fn ffi_svc_flight_catalog_search(
  self_ : FlightCatalog,
  query : FlightQuery,
) -> @ffi.Js =
  #| (self_, query) => self_.search(query)

///|
extern "js" fn ffi_svc_lodging_catalog_search(
  self_ : LodgingCatalog,
  query : LodgingQuery,
) -> @ffi.Js =
  #| (self_, query) => self_.search(query)

///|
extern "js" fn ffi_svc_activity_catalog_search(
  self_ : ActivityCatalog,
  query : ActivityQuery,
) -> @ffi.Js =
  #| (self_, query) => self_.search(query)

///|
extern "js" fn ffi_svc_travel_guidance_instructions(
  self_ : TravelGuidance,
  input : TripRequest,
) -> @ffi.Js =
  #| (self_, input) => self_.instructions(input)

///|
extern "js" fn ffi_travel_planner_toolkit_layer() -> @ffi.Js =
  #| () => import("@yielded/agent-testing/travel-planner").then((m) => m.TravelPlannerToolkitLayer)

///|
extern "js" fn ffi_travel_planner_flight_catalog_layer() -> @ffi.Js =
  #| () => import("@yielded/agent-testing/travel-planner").then((m) => m.FlightCatalogLayer)

///|
extern "js" fn ffi_travel_planner_lodging_catalog_layer() -> @ffi.Js =
  #| () => import("@yielded/agent-testing/travel-planner").then((m) => m.LodgingCatalogLayer)

///|
extern "js" fn ffi_travel_planner_activity_catalog_layer() -> @ffi.Js =
  #| () => import("@yielded/agent-testing/travel-planner").then((m) => m.ActivityCatalogLayer)

///|
extern "js" fn ffi_travel_planner_travel_guidance_layer() -> @ffi.Js =
  #| () => import("@yielded/agent-testing/travel-planner").then((m) => m.TravelGuidanceLayer)

///|
extern "js" fn ffi_travel_planner_deterministic_id_generator_layer() -> @ffi.Js =
  #| () => import("@yielded/agent-testing/travel-planner").then((m) => m.DeterministicIdGeneratorLayer)

///|
extern "js" fn ffi_travel_planner_runtime_layer() -> @ffi.Js =
  #| () => import("@yielded/agent-testing/travel-planner").then((m) => m.TravelPlannerRuntimeLayer)

///|
#module("@yielded/agent-testing/travel-planner")
extern "js" fn ffi_travel_planner_phase4_travel_planner_submit_options(
  thread_id : String,
  idempotency_key : String,
) -> DurableSubmitOptions = "phase4TravelPlannerSubmitOptions"

///|
extern "js" fn ffi_travel_planner_phase4_toolkit_layer() -> @ffi.Js =
  #| () => import("@yielded/agent-testing/travel-planner").then((m) => m.TravelPlannerPhase4ToolkitLayer)

///|
extern "js" fn ffi_travel_planner_phase4_travel_planner_worker_layer() -> @ffi.Js =
  #| () => import("@yielded/agent-testing/travel-planner").then((m) => m.phase4TravelPlannerWorkerLayer)

///|
extern "js" fn ffi_travel_planner_phase6_planner_model() -> @ffi.Js =
  #| () => import("@yielded/agent-testing/travel-planner").then((m) => m.phase6PlannerModel)

///|
extern "js" fn ffi_svc_destination_guide_lookup(
  self_ : DestinationGuide,
  query : DestinationQuery,
) -> @ffi.Js =
  #| (self_, query) => self_.lookup(query)

///|
extern "js" fn ffi_travel_planner_destination_researcher_toolkit_layer() -> @ffi.Js =
  #| () => import("@yielded/agent-testing/travel-planner").then((m) => m.DestinationResearcherToolkitLayer)

///|
#module("@yielded/agent-testing/travel-planner")
extern "js" fn ffi_travel_planner_destination_lookup(
  query : DestinationQuery,
) -> @ffi.Js = "destinationLookup"

///|
#module("@yielded/agent-testing/travel-planner")
extern "js" fn ffi_travel_planner_destination_report_for(
  destination : String,
) -> DestinationReport = "destinationReportFor"

///|
#module("@yielded/agent-testing/travel-planner")
extern "js" fn ffi_travel_planner_encoded_destination_report(
  destination : String,
) -> String = "encodedDestinationReport"

///|
extern "js" fn ffi_travel_planner_destination_guide_layer() -> @ffi.Js =
  #| () => import("@yielded/agent-testing/travel-planner").then((m) => m.DestinationGuideLayer)

///|
extern "js" fn ffi_travel_planner_destination_research_support_layer() -> @ffi.Js =
  #| () => import("@yielded/agent-testing/travel-planner").then((m) => m.DestinationResearchSupportLayer)

///|
extern "js" fn ffi_svc_research_dispatch_gate_await_dispatch(
  self_ : ResearchDispatchGate,
  destination : String,
) -> @ffi.Js =
  #| (self_, destination) => self_.awaitDispatch(destination)

///|
#module("@yielded/agent-testing/travel-planner")
extern "js" fn ffi_travel_planner_map_research_child_failure(
  failure : @ffi.Js,
) -> @ffi.Js = "mapResearchChildFailure"

///|
#module("@yielded/agent-testing/travel-planner")
extern "js" fn ffi_travel_planner_destination_research_handlers_layer(
  child_binding : RuntimeBinding,
) -> @ffi.Js = "destinationResearchHandlersLayer"

///|
#module("@yielded/agent-testing/travel-planner")
extern "js" fn ffi_travel_planner_coordinator_research_turn(
  calls : @ffi.Js,
) -> ScriptedTurnInput = "coordinatorResearchTurn"

///|
#module("@yielded/agent-testing/travel-planner")
extern "js" fn ffi_travel_planner_coordinator_shortlist_turn(
  shortlist : DestinationShortlist,
) -> ScriptedTurnInput = "coordinatorShortlistTurn"

///|
#module("@yielded/agent-testing/travel-planner")
extern "js" fn ffi_travel_planner_researcher_happy_path_turns(
  destination : String,
) -> TravelPlannerResearcherHappyPathTurnsOut = "researcherHappyPathTurns"

///|
#module("@yielded/agent-testing/travel-planner")
extern "js" fn ffi_travel_planner_make_destination_researcher_model(
  destinations : @ffi.Js,
) -> @ffi.Js = "makeDestinationResearcherModel"

///|
#module("@yielded/agent-testing/travel-planner")
extern "js" fn ffi_travel_planner_s2_travel_planner_submit_options(
  thread_id : String,
  idempotency_key : String,
) -> DurableSubmitOptions = "s2TravelPlannerSubmitOptions"

///|
#module("@yielded/agent-testing/travel-planner")
extern "js" fn ffi_travel_planner_durable_child_lookup_call_id(
  destination : String,
) -> String = "durableChildLookupCallId"

///|
#module("@yielded/agent-testing/travel-planner")
extern "js" fn ffi_travel_planner_durable_research_finding(
  destination : String,
) -> TravelPlannerDurableResearchFindingOut = "durableResearchFinding"

///|
#module("@yielded/agent-testing/travel-planner")
extern "js" fn ffi_travel_planner_durable_research_shortlist(
  destination : String,
) -> DestinationShortlist = "durableResearchShortlist"

///|
#module("@yielded/agent-testing/travel-planner")
extern "js" fn ffi_travel_planner_encoded_destination_facts(
  destination : String,
) -> @ffi.Js = "encodedDestinationFacts"

///|
#module("@yielded/agent-testing/travel-planner")
extern "js" fn ffi_travel_planner_make_invocation_counting_model(
  name : String,
  script : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "makeInvocationCountingModel"

///|
#module("@yielded/agent-testing/travel-planner")
extern "js" fn ffi_travel_planner_durable_destination_research_handlers_layer(
  child_binding : RuntimeBinding,
) -> @ffi.Js = "durableDestinationResearchHandlersLayer"

///|
extern "js" fn ffi_opts_travel_planner_options(
  destination : @ffi.Js,
  focus : @ffi.Js,
) -> @ffi.Js =
  #| (destination, focus) => {
  #|   const _o = {};
  #|   if (destination !== undefined) _o["destination"] = destination;
  #|   if (focus !== undefined) _o["focus"] = focus;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("@yielded/agent-testing/travel-planner")
extern "js" fn ffi_travel_planner_make_durable_research_harness(
  options : @ffi.Js,
) -> @ffi.Js = "makeDurableResearchHarness"

///|
extern "js" fn ffi_get_activity_search_result_activities(
  self_ : ActivitySearchResult,
) -> @ffi.Js =
  #| (self_) => self_.activities

///|
extern "js" fn ffi_get_destination_facts_destination(
  self_ : DestinationFacts,
) -> String =
  #| (self_) => self_.destination

///|
extern "js" fn ffi_get_destination_facts_highlights(
  self_ : DestinationFacts,
) -> @ffi.Js =
  #| (self_) => self_.highlights

///|
extern "js" fn ffi_get_destination_facts_advisory(
  self_ : DestinationFacts,
) -> String =
  #| (self_) => self_.advisory

///|
extern "js" fn ffi_get_destination_report_destination(
  self_ : DestinationReport,
) -> String =
  #| (self_) => self_.destination

///|
extern "js" fn ffi_get_destination_report_highlights(
  self_ : DestinationReport,
) -> @ffi.Js =
  #| (self_) => self_.highlights

///|
extern "js" fn ffi_get_destination_report_advisory(
  self_ : DestinationReport,
) -> String =
  #| (self_) => self_.advisory

///|
extern "js" fn ffi_get_destination_shortlist_next_action(
  self_ : DestinationShortlist,
) -> String =
  #| (self_) => self_.nextAction

///|
extern "js" fn ffi_get_document_summary_document_id(
  self_ : DocumentSummary,
) -> String =
  #| (self_) => self_.documentId

///|
extern "js" fn ffi_get_document_summary_summary(
  self_ : DocumentSummary,
) -> String =
  #| (self_) => self_.summary

///|
extern "js" fn ffi_get_durable_submit_options_thread_id(
  self_ : DurableSubmitOptions,
) -> String =
  #| (self_) => self_.threadId

///|
extern "js" fn ffi_get_durable_submit_options_principal(
  self_ : DurableSubmitOptions,
) -> String =
  #| (self_) => self_.principal

///|
extern "js" fn ffi_get_durable_submit_options_idempotency_key(
  self_ : DurableSubmitOptions,
) -> String =
  #| (self_) => self_.idempotencyKey

///|
extern "js" fn ffi_get_durable_submit_options_admission_group(
  self_ : DurableSubmitOptions,
) -> @ffi.Js =
  #| (self_) => self_.admissionGroup

///|
extern "js" fn ffi_get_flight_option_quote_id(self_ : FlightOption) -> String =
  #| (self_) => self_.quoteId

///|
extern "js" fn ffi_get_flight_option_flight(self_ : FlightOption) -> String =
  #| (self_) => self_.flight

///|
extern "js" fn ffi_get_flight_option_estimated_cents(
  self_ : FlightOption,
) -> Double =
  #| (self_) => self_.estimatedCents

///|
extern "js" fn ffi_get_flight_option_currency(self_ : FlightOption) -> String =
  #| (self_) => self_.currency

///|
extern "js" fn ffi_get_lodging_option_lodging(self_ : LodgingOption) -> String =
  #| (self_) => self_.lodging

///|
extern "js" fn ffi_get_lodging_option_estimated_cents(
  self_ : LodgingOption,
) -> Double =
  #| (self_) => self_.estimatedCents

///|
extern "js" fn ffi_get_lodging_option_currency(self_ : LodgingOption) -> String =
  #| (self_) => self_.currency

///|
extern "js" fn ffi_get_research_digest_next_action(
  self_ : ResearchDigest,
) -> String =
  #| (self_) => self_.nextAction

///|
extern "js" fn ffi_get_research_document_document_id(
  self_ : ResearchDocument,
) -> String =
  #| (self_) => self_.documentId

///|
extern "js" fn ffi_get_research_document_title(
  self_ : ResearchDocument,
) -> String =
  #| (self_) => self_.title

///|
extern "js" fn ffi_get_research_document_body(
  self_ : ResearchDocument,
) -> String =
  #| (self_) => self_.body

///|
extern "js" fn ffi_get_travel_planner_durable_research_finding_out_destination(
  self_ : TravelPlannerDurableResearchFindingOut,
) -> String =
  #| (self_) => self_.destination

///|
extern "js" fn ffi_get_travel_planner_durable_research_finding_out_summary(
  self_ : TravelPlannerDurableResearchFindingOut,
) -> String =
  #| (self_) => self_.summary
