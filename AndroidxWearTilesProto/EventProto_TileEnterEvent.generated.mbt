///|
/// java: androidx.wear.tiles.proto.EventProto$TileEnterEvent
/// shell: name only
pub struct EventProto_TileEnterEvent(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for EventProto_TileEnterEvent with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for EventProto_TileEnterEvent with fn from_jobject(
  obj,
) {
  EventProto_TileEnterEvent(obj)
}

///|
pub impl @JniRuntime.JavaObject for EventProto_TileEnterEvent with fn static_class_name() {
  Some(b"androidx/wear/tiles/proto/EventProto$TileEnterEvent")
}

///|
pub impl Eq for EventProto_TileEnterEvent with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for EventProto_TileEnterEvent with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for EventProto_TileEnterEvent with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend EventProto_TileEnterEvent with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend EventProto_TileEnterEvent with Eq::{equal, not_equal}

///|
pub extend EventProto_TileEnterEvent with Hash::{hash_combine, hash}

///|
pub extend EventProto_TileEnterEvent with Show::{output, to_string}

///|
pub impl @debug.Debug for EventProto_TileEnterEvent with fn to_repr(self) {
  @debug.Repr::opaque_(
    "EventProto_TileEnterEvent",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend EventProto_TileEnterEvent with @debug.Debug::{to_repr}

///|
pub(open) trait IsEventProto_TileEnterEvent {
  fn as_event_proto_tile_enter_event(Self) -> EventProto_TileEnterEvent
}

///|
pub impl IsEventProto_TileEnterEvent for EventProto_TileEnterEvent with fn as_event_proto_tile_enter_event(
  self,
) {
  self
}

///|
pub extend EventProto_TileEnterEvent with IsEventProto_TileEnterEvent::{
  as_event_proto_tile_enter_event,
}

///|
pub impl IsEventProto_TileEnterEventOrBuilder for EventProto_TileEnterEvent with fn as_event_proto_tile_enter_event_or_builder(
  self,
) {
  EventProto_TileEnterEventOrBuilder::from_jobject(self.0)
}

///|
pub extend EventProto_TileEnterEvent with IsEventProto_TileEnterEventOrBuilder::{
  as_event_proto_tile_enter_event_or_builder,
}
