///|
/// java: androidx.wear.tiles.proto.EventProto$TileInteractionEvent
/// shell: name only
pub struct EventProto_TileInteractionEvent(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for EventProto_TileInteractionEvent with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for EventProto_TileInteractionEvent with fn from_jobject(
  obj,
) {
  EventProto_TileInteractionEvent(obj)
}

///|
pub impl @JniRuntime.JavaObject for EventProto_TileInteractionEvent with fn static_class_name() {
  Some(b"androidx/wear/tiles/proto/EventProto$TileInteractionEvent")
}

///|
pub impl Eq for EventProto_TileInteractionEvent with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for EventProto_TileInteractionEvent with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for EventProto_TileInteractionEvent with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend EventProto_TileInteractionEvent with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend EventProto_TileInteractionEvent with Eq::{equal, not_equal}

///|
pub extend EventProto_TileInteractionEvent with Hash::{hash_combine, hash}

///|
pub extend EventProto_TileInteractionEvent with Show::{output, to_string}

///|
pub impl @debug.Debug for EventProto_TileInteractionEvent with fn to_repr(self) {
  @debug.Repr::opaque_(
    "EventProto_TileInteractionEvent",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend EventProto_TileInteractionEvent with @debug.Debug::{to_repr}

///|
pub(open) trait IsEventProto_TileInteractionEvent {
  fn as_event_proto_tile_interaction_event(Self) -> EventProto_TileInteractionEvent
}

///|
pub impl IsEventProto_TileInteractionEvent for EventProto_TileInteractionEvent with fn as_event_proto_tile_interaction_event(
  self,
) {
  self
}

///|
pub extend EventProto_TileInteractionEvent with IsEventProto_TileInteractionEvent::{
  as_event_proto_tile_interaction_event,
}

///|
pub impl IsEventProto_TileInteractionEventOrBuilder for EventProto_TileInteractionEvent with fn as_event_proto_tile_interaction_event_or_builder(
  self,
) {
  EventProto_TileInteractionEventOrBuilder::from_jobject(self.0)
}

///|
pub extend EventProto_TileInteractionEvent with IsEventProto_TileInteractionEventOrBuilder::{
  as_event_proto_tile_interaction_event_or_builder,
}
