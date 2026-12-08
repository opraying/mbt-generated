///|
/// java: androidx.wear.tiles.proto.EventProto$TileRemoveEvent
/// shell: name only
pub struct EventProto_TileRemoveEvent(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for EventProto_TileRemoveEvent with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for EventProto_TileRemoveEvent with fn from_jobject(
  obj,
) {
  EventProto_TileRemoveEvent(obj)
}

///|
pub impl @JniRuntime.JavaObject for EventProto_TileRemoveEvent with fn static_class_name() {
  Some(b"androidx/wear/tiles/proto/EventProto$TileRemoveEvent")
}

///|
pub impl Eq for EventProto_TileRemoveEvent with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for EventProto_TileRemoveEvent with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for EventProto_TileRemoveEvent with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend EventProto_TileRemoveEvent with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend EventProto_TileRemoveEvent with Eq::{equal, not_equal}

///|
pub extend EventProto_TileRemoveEvent with Hash::{hash_combine, hash}

///|
pub extend EventProto_TileRemoveEvent with Show::{output, to_string}

///|
pub impl @debug.Debug for EventProto_TileRemoveEvent with fn to_repr(self) {
  @debug.Repr::opaque_(
    "EventProto_TileRemoveEvent",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend EventProto_TileRemoveEvent with @debug.Debug::{to_repr}

///|
pub(open) trait IsEventProto_TileRemoveEvent {
  fn as_event_proto_tile_remove_event(Self) -> EventProto_TileRemoveEvent
}

///|
pub impl IsEventProto_TileRemoveEvent for EventProto_TileRemoveEvent with fn as_event_proto_tile_remove_event(
  self,
) {
  self
}

///|
pub extend EventProto_TileRemoveEvent with IsEventProto_TileRemoveEvent::{
  as_event_proto_tile_remove_event,
}

///|
pub impl IsEventProto_TileRemoveEventOrBuilder for EventProto_TileRemoveEvent with fn as_event_proto_tile_remove_event_or_builder(
  self,
) {
  EventProto_TileRemoveEventOrBuilder::from_jobject(self.0)
}

///|
pub extend EventProto_TileRemoveEvent with IsEventProto_TileRemoveEventOrBuilder::{
  as_event_proto_tile_remove_event_or_builder,
}
