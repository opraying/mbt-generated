///|
/// java: androidx.wear.tiles.proto.EventProto$TileLeaveEvent
/// shell: name only
pub struct EventProto_TileLeaveEvent(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for EventProto_TileLeaveEvent with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for EventProto_TileLeaveEvent with fn from_jobject(
  obj,
) {
  EventProto_TileLeaveEvent(obj)
}

///|
pub impl @JniRuntime.JavaObject for EventProto_TileLeaveEvent with fn static_class_name() {
  Some(b"androidx/wear/tiles/proto/EventProto$TileLeaveEvent")
}

///|
pub impl Eq for EventProto_TileLeaveEvent with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for EventProto_TileLeaveEvent with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for EventProto_TileLeaveEvent with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend EventProto_TileLeaveEvent with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend EventProto_TileLeaveEvent with Eq::{equal, not_equal}

///|
pub extend EventProto_TileLeaveEvent with Hash::{hash_combine, hash}

///|
pub extend EventProto_TileLeaveEvent with Show::{output, to_string}

///|
pub impl @debug.Debug for EventProto_TileLeaveEvent with fn to_repr(self) {
  @debug.Repr::opaque_(
    "EventProto_TileLeaveEvent",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend EventProto_TileLeaveEvent with @debug.Debug::{to_repr}

///|
pub(open) trait IsEventProto_TileLeaveEvent {
  fn as_event_proto_tile_leave_event(Self) -> EventProto_TileLeaveEvent
}

///|
pub impl IsEventProto_TileLeaveEvent for EventProto_TileLeaveEvent with fn as_event_proto_tile_leave_event(
  self,
) {
  self
}

///|
pub extend EventProto_TileLeaveEvent with IsEventProto_TileLeaveEvent::{
  as_event_proto_tile_leave_event,
}

///|
pub impl IsEventProto_TileLeaveEventOrBuilder for EventProto_TileLeaveEvent with fn as_event_proto_tile_leave_event_or_builder(
  self,
) {
  EventProto_TileLeaveEventOrBuilder::from_jobject(self.0)
}

///|
pub extend EventProto_TileLeaveEvent with IsEventProto_TileLeaveEventOrBuilder::{
  as_event_proto_tile_leave_event_or_builder,
}
