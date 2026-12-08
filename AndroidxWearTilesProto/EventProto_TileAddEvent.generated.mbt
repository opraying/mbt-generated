///|
/// java: androidx.wear.tiles.proto.EventProto$TileAddEvent
/// shell: name only
pub struct EventProto_TileAddEvent(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for EventProto_TileAddEvent with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for EventProto_TileAddEvent with fn from_jobject(
  obj,
) {
  EventProto_TileAddEvent(obj)
}

///|
pub impl @JniRuntime.JavaObject for EventProto_TileAddEvent with fn static_class_name() {
  Some(b"androidx/wear/tiles/proto/EventProto$TileAddEvent")
}

///|
pub impl Eq for EventProto_TileAddEvent with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for EventProto_TileAddEvent with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for EventProto_TileAddEvent with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend EventProto_TileAddEvent with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend EventProto_TileAddEvent with Eq::{equal, not_equal}

///|
pub extend EventProto_TileAddEvent with Hash::{hash_combine, hash}

///|
pub extend EventProto_TileAddEvent with Show::{output, to_string}

///|
pub impl @debug.Debug for EventProto_TileAddEvent with fn to_repr(self) {
  @debug.Repr::opaque_(
    "EventProto_TileAddEvent",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend EventProto_TileAddEvent with @debug.Debug::{to_repr}

///|
pub(open) trait IsEventProto_TileAddEvent {
  fn as_event_proto_tile_add_event(Self) -> EventProto_TileAddEvent
}

///|
pub impl IsEventProto_TileAddEvent for EventProto_TileAddEvent with fn as_event_proto_tile_add_event(
  self,
) {
  self
}

///|
pub extend EventProto_TileAddEvent with IsEventProto_TileAddEvent::{
  as_event_proto_tile_add_event,
}

///|
pub impl IsEventProto_TileAddEventOrBuilder for EventProto_TileAddEvent with fn as_event_proto_tile_add_event_or_builder(
  self,
) {
  EventProto_TileAddEventOrBuilder::from_jobject(self.0)
}

///|
pub extend EventProto_TileAddEvent with IsEventProto_TileAddEventOrBuilder::{
  as_event_proto_tile_add_event_or_builder,
}
