// Generated auxiliary types and named string-union enums by scripts/gen-agent.mjs for AgentTesting. Do not edit.

///|
/// - **Extension**: Generated opaque handle for `AgentTesting`.
#external
pub type ActivityQuery

///|
/// - **Extension**: Generated opaque handle for `AgentTesting`.
#external
pub type ActivitySearchResult

///|
/// Read the `activities` field of `ActivitySearchResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-testing/travel-planner.ActivityCatalog.search` (`activities: readonly string[]`).
pub fn ActivitySearchResult::activities(
  self : ActivitySearchResult,
) -> Array[String] {
  let _ja0 : FixedArray[String] = ffi_get_activity_search_result_activities(
    self,
  ).cast()
  Array::from_fixed_array(_ja0)
}

///|
/// - **Extension**: Generated opaque handle for `AgentTesting`.
#external
pub type CodeExecutorConformanceCase

///|
/// - **Extension**: Generated opaque handle for `AgentTesting`.
#external
pub type CodeExecutorConformanceOptions

///|
/// - **Extension**: Generated opaque handle for `AgentTesting`.
#external
pub type DestinationFacts

///|
/// Read the `destination` field of `DestinationFacts`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-testing/travel-planner.DestinationGuide.lookup` (`destination: string & Brand<"@effect-agent/testing/travel-planner/AirportCode">`).
pub fn DestinationFacts::destination(self : DestinationFacts) -> String {
  ffi_get_destination_facts_destination(self)
}

///|
/// Read the `highlights` field of `DestinationFacts`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-testing/travel-planner.DestinationGuide.lookup` (`highlights: readonly string[]`).
pub fn DestinationFacts::highlights(self : DestinationFacts) -> Array[String] {
  let _ja0 : FixedArray[String] = ffi_get_destination_facts_highlights(self).cast()
  Array::from_fixed_array(_ja0)
}

///|
/// Read the `advisory` field of `DestinationFacts`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-testing/travel-planner.DestinationGuide.lookup` (`advisory: string`).
pub fn DestinationFacts::advisory(self : DestinationFacts) -> String {
  ffi_get_destination_facts_advisory(self)
}

///|
/// - **Extension**: Generated opaque handle for `AgentTesting`.
#external
pub type DestinationQuery

///|
/// - **Extension**: Generated opaque handle for `AgentTesting`.
#external
pub type DestinationReport

///|
/// Read the `destination` field of `DestinationReport`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-testing/travel-planner.destinationReportFor` (`destination: string & Brand<"@effect-agent/testing/travel-planner/AirportCode">`).
pub fn DestinationReport::destination(self : DestinationReport) -> String {
  ffi_get_destination_report_destination(self)
}

///|
/// Read the `highlights` field of `DestinationReport`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-testing/travel-planner.destinationReportFor` (`highlights: readonly string[]`).
pub fn DestinationReport::highlights(self : DestinationReport) -> Array[String] {
  let _ja0 : FixedArray[String] = ffi_get_destination_report_highlights(self).cast()
  Array::from_fixed_array(_ja0)
}

///|
/// Read the `advisory` field of `DestinationReport`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-testing/travel-planner.destinationReportFor` (`advisory: string`).
pub fn DestinationReport::advisory(self : DestinationReport) -> String {
  ffi_get_destination_report_advisory(self)
}

///|
/// - **Extension**: Generated opaque handle for `AgentTesting`.
#external
pub type DestinationResearchCall

///|
/// - **Extension**: Generated opaque handle for `AgentTesting`.
#external
pub type DestinationShortlist

///|
/// Read the `nextAction` field of `DestinationShortlist`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-testing/travel-planner.durableResearchShortlist` (`nextAction: "review"`).
pub fn DestinationShortlist::next_action(self : DestinationShortlist) -> String {
  ffi_get_destination_shortlist_next_action(self)
}

///|
/// - **Extension**: Generated opaque handle for `AgentTesting`.
#external
pub type DocsResearcherHarness

///|
/// - **Extension**: Generated opaque handle for `AgentTesting`.
#external
pub type DocumentQuery

///|
/// - **Extension**: Generated opaque handle for `AgentTesting`.
#external
pub type DocumentSummary

///|
/// Read the `documentId` field of `DocumentSummary`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-testing/docs-researcher.documentSummaryFor` (`documentId: string & Brand<"@effect-agent/testing/docs-researcher/ResearchDocumentId">`).
pub fn DocumentSummary::document_id(self : DocumentSummary) -> String {
  ffi_get_document_summary_document_id(self)
}

///|
/// Read the `summary` field of `DocumentSummary`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-testing/docs-researcher.documentSummaryFor` (`summary: string`).
pub fn DocumentSummary::summary(self : DocumentSummary) -> String {
  ffi_get_document_summary_summary(self)
}

///|
/// - **Extension**: Generated opaque handle for `AgentTesting`.
#external
pub type DurableResearchHarness

///|
/// - **Extension**: Generated opaque handle for `AgentTesting`.
#external
pub type DurableSubmitOptions

///|
/// Read the `threadId` field of `DurableSubmitOptions`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-testing/docs-researcher.docsResearcherSubmitOptions` (`threadId: string & Brand<"@effect-agent/core/ThreadId">`).
pub fn DurableSubmitOptions::thread_id(self : DurableSubmitOptions) -> String {
  ffi_get_durable_submit_options_thread_id(self)
}

///|
/// Read the `principal` field of `DurableSubmitOptions`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-testing/docs-researcher.docsResearcherSubmitOptions` (`principal: string & Brand<"@effect-agent/thread/Principal">`).
pub fn DurableSubmitOptions::principal(self : DurableSubmitOptions) -> String {
  ffi_get_durable_submit_options_principal(self)
}

///|
/// Read the `idempotencyKey` field of `DurableSubmitOptions`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-testing/docs-researcher.docsResearcherSubmitOptions` (`idempotencyKey: string & Brand<"@effect-agent/thread/IdempotencyKey">`).
pub fn DurableSubmitOptions::idempotency_key(
  self : DurableSubmitOptions,
) -> String {
  ffi_get_durable_submit_options_idempotency_key(self)
}

///|
/// Read the `admissionGroup` field of `DurableSubmitOptions`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-testing/docs-researcher.docsResearcherSubmitOptions` (`admissionGroup?: string | undefined`).
pub fn DurableSubmitOptions::admission_group(
  self : DurableSubmitOptions,
) -> String? {
  let _jo0 = ffi_get_durable_submit_options_admission_group(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `AgentTesting`.
#external
pub type FlightOption

///|
/// Read the `quoteId` field of `FlightOption`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-testing/travel-planner.FlightCatalog.search` (`quoteId: string & Brand<"@effect-agent/testing/travel-planner/QuoteId">`).
pub fn FlightOption::quote_id(self : FlightOption) -> String {
  ffi_get_flight_option_quote_id(self)
}

///|
/// Read the `flight` field of `FlightOption`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-testing/travel-planner.FlightCatalog.search` (`flight: string`).
pub fn FlightOption::flight(self : FlightOption) -> String {
  ffi_get_flight_option_flight(self)
}

///|
/// Read the `estimatedCents` field of `FlightOption`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-testing/travel-planner.FlightCatalog.search` (`estimatedCents: number`).
pub fn FlightOption::estimated_cents(self : FlightOption) -> Double {
  ffi_get_flight_option_estimated_cents(self)
}

///|
/// Read the `currency` field of `FlightOption`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-testing/travel-planner.FlightCatalog.search` (`currency: "USD"`).
pub fn FlightOption::currency(self : FlightOption) -> String {
  ffi_get_flight_option_currency(self)
}

///|
/// - **Extension**: Generated opaque handle for `AgentTesting`.
#external
pub type FlightQuery

///|
/// - **Extension**: Generated opaque handle for `AgentTesting`.
#external
pub type LodgingOption

///|
/// Read the `lodging` field of `LodgingOption`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-testing/travel-planner.LodgingCatalog.search` (`lodging: string`).
pub fn LodgingOption::lodging(self : LodgingOption) -> String {
  ffi_get_lodging_option_lodging(self)
}

///|
/// Read the `estimatedCents` field of `LodgingOption`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-testing/travel-planner.LodgingCatalog.search` (`estimatedCents: number`).
pub fn LodgingOption::estimated_cents(self : LodgingOption) -> Double {
  ffi_get_lodging_option_estimated_cents(self)
}

///|
/// Read the `currency` field of `LodgingOption`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-testing/travel-planner.LodgingCatalog.search` (`currency: "USD"`).
pub fn LodgingOption::currency(self : LodgingOption) -> String {
  ffi_get_lodging_option_currency(self)
}

///|
/// - **Extension**: Generated opaque handle for `AgentTesting`.
#external
pub type LodgingQuery

///|
/// - **Extension**: Generated opaque handle for `AgentTesting`.
#external
pub type ResearchDigest

///|
/// Read the `nextAction` field of `ResearchDigest`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-testing/docs-researcher.expectedResearchDigest` (`nextAction: "review"`).
pub fn ResearchDigest::next_action(self : ResearchDigest) -> String {
  ffi_get_research_digest_next_action(self)
}

///|
/// - **Extension**: Generated opaque handle for `AgentTesting`.
#external
pub type ResearchDocument

///|
/// Read the `documentId` field of `ResearchDocument`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-testing/docs-researcher.DocumentLibrary.fetch` (`documentId: string & Brand<"@effect-agent/testing/docs-researcher/ResearchDocumentId">`).
pub fn ResearchDocument::document_id(self : ResearchDocument) -> String {
  ffi_get_research_document_document_id(self)
}

///|
/// Read the `title` field of `ResearchDocument`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-testing/docs-researcher.DocumentLibrary.fetch` (`title: string`).
pub fn ResearchDocument::title(self : ResearchDocument) -> String {
  ffi_get_research_document_title(self)
}

///|
/// Read the `body` field of `ResearchDocument`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-testing/docs-researcher.DocumentLibrary.fetch` (`body: string`).
pub fn ResearchDocument::body(self : ResearchDocument) -> String {
  ffi_get_research_document_body(self)
}

///|
/// - **Extension**: Generated opaque handle for `AgentTesting`.
#external
pub type RuntimeBinding

///|
/// - **Extension**: Generated opaque handle for `AgentTesting`.
#external
pub type ScriptedTurnInput

///|
/// - **Extension**: Generated opaque handle for `AgentTesting`.
#external
pub type StreamPartEncoded

///|
/// - **Extension**: Generated opaque handle for `AgentTesting`.
#external
pub type TravelPlannerDurableResearchFindingOut

///|
/// Read the `destination` field of `TravelPlannerDurableResearchFindingOut`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-testing/travel-planner.durableResearchFinding` (`destination: string & Brand<"@effect-agent/testing/travel-planner/AirportCode">`).
pub fn TravelPlannerDurableResearchFindingOut::destination(
  self : TravelPlannerDurableResearchFindingOut,
) -> String {
  ffi_get_travel_planner_durable_research_finding_out_destination(self)
}

///|
/// Read the `summary` field of `TravelPlannerDurableResearchFindingOut`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-testing/travel-planner.durableResearchFinding` (`summary: string`).
pub fn TravelPlannerDurableResearchFindingOut::summary(
  self : TravelPlannerDurableResearchFindingOut,
) -> String {
  ffi_get_travel_planner_durable_research_finding_out_summary(self)
}

///|
/// - **Extension**: Generated opaque handle for `AgentTesting`.
#external
pub type TravelPlannerMakeDestinationResearcherModelResult

///|
/// - **Extension**: Generated opaque handle for `AgentTesting`.
#external
pub type TravelPlannerMakeInvocationCountingModelResult

///|
/// - **Extension**: Generated opaque handle for `AgentTesting`.
#external
pub type TravelPlannerResearcherHappyPathTurnsOut

///|
/// - **Extension**: Generated opaque handle for `AgentTesting`.
#external
pub type TripRequest
