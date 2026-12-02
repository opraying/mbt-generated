// Generated layer environments by scripts/gen-agent.mjs for AgentTesting. Do not edit.

///|
/// Services provided together by one upstream layer.
///
/// - **Extension**: Generated phantom environment for `ActivityCatalog`, `FlightCatalog`, `LodgingCatalog`, `@Agent.RunContextPreparation`, `@Agent.Store`, `@Agent.ThreadHistory`, `TravelGuidance`, `@Ai.ToolHandlers`.
#warnings("-struct_never_constructed")
pub struct TravelPlannerProvided {
  activity_catalog : @Effect.Provided[ActivityCatalog]
  flight_catalog : @Effect.Provided[FlightCatalog]
  lodging_catalog : @Effect.Provided[LodgingCatalog]
  run_context_preparation : @Effect.Provided[@Agent.RunContextPreparation]
  store : @Effect.Provided[@Agent.Store]
  thread_history : @Effect.Provided[@Agent.ThreadHistory]
  travel_guidance : @Effect.Provided[TravelGuidance]
  tool_handlers : @Effect.Provided[@Ai.ToolHandlers]
}

///|
pub impl HasActivityCatalog for TravelPlannerProvided with fn activity_catalog_cap(
  self,
) {
  self.activity_catalog
}

///|
pub impl HasFlightCatalog for TravelPlannerProvided with fn flight_catalog_cap(
  self,
) {
  self.flight_catalog
}

///|
pub impl HasLodgingCatalog for TravelPlannerProvided with fn lodging_catalog_cap(
  self,
) {
  self.lodging_catalog
}

///|
pub impl @Agent.HasRunContextPreparation for TravelPlannerProvided with fn run_context_preparation_cap(
  self,
) {
  self.run_context_preparation
}

///|
pub impl @Agent.HasStore for TravelPlannerProvided with fn store_cap(self) {
  self.store
}

///|
pub impl @Agent.HasThreadHistory for TravelPlannerProvided with fn thread_history_cap(
  self,
) {
  self.thread_history
}

///|
pub impl HasTravelGuidance for TravelPlannerProvided with fn travel_guidance_cap(
  self,
) {
  self.travel_guidance
}

///|
pub impl @Ai.HasToolHandlers for TravelPlannerProvided with fn tool_handlers_cap(
  self,
) {
  self.tool_handlers
}

///|
/// Services provided together by one upstream layer.
///
/// - **Extension**: Generated phantom environment for `ActivityCatalog`, `FlightCatalog`, `LodgingCatalog`, `TravelGuidance`, `@Ai.ToolHandlers`.
#warnings("-struct_never_constructed")
pub struct TravelPlannerProvided2 {
  activity_catalog : @Effect.Provided[ActivityCatalog]
  flight_catalog : @Effect.Provided[FlightCatalog]
  lodging_catalog : @Effect.Provided[LodgingCatalog]
  travel_guidance : @Effect.Provided[TravelGuidance]
  tool_handlers : @Effect.Provided[@Ai.ToolHandlers]
}

///|
pub impl HasActivityCatalog for TravelPlannerProvided2 with fn activity_catalog_cap(
  self,
) {
  self.activity_catalog
}

///|
pub impl HasFlightCatalog for TravelPlannerProvided2 with fn flight_catalog_cap(
  self,
) {
  self.flight_catalog
}

///|
pub impl HasLodgingCatalog for TravelPlannerProvided2 with fn lodging_catalog_cap(
  self,
) {
  self.lodging_catalog
}

///|
pub impl HasTravelGuidance for TravelPlannerProvided2 with fn travel_guidance_cap(
  self,
) {
  self.travel_guidance
}

///|
pub impl @Ai.HasToolHandlers for TravelPlannerProvided2 with fn tool_handlers_cap(
  self,
) {
  self.tool_handlers
}

///|
/// Services provided together by one upstream layer.
///
/// - **Extension**: Generated phantom environment for `DestinationGuide`, `@Ai.ToolHandlers`.
#warnings("-struct_never_constructed")
pub struct TravelPlannerProvided3 {
  destination_guide : @Effect.Provided[DestinationGuide]
  tool_handlers : @Effect.Provided[@Ai.ToolHandlers]
}

///|
pub impl HasDestinationGuide for TravelPlannerProvided3 with fn destination_guide_cap(
  self,
) {
  self.destination_guide
}

///|
pub impl @Ai.HasToolHandlers for TravelPlannerProvided3 with fn tool_handlers_cap(
  self,
) {
  self.tool_handlers
}
