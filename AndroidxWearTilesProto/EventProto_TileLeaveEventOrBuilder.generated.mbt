///|
/// java: androidx.wear.tiles.proto.EventProto$TileLeaveEventOrBuilder
/// shell: name only
pub struct EventProto_TileLeaveEventOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for EventProto_TileLeaveEventOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for EventProto_TileLeaveEventOrBuilder with fn from_jobject(
  obj,
) {
  EventProto_TileLeaveEventOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for EventProto_TileLeaveEventOrBuilder with fn static_class_name() {
  Some(b"androidx/wear/tiles/proto/EventProto$TileLeaveEventOrBuilder")
}

///|
pub impl Eq for EventProto_TileLeaveEventOrBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for EventProto_TileLeaveEventOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for EventProto_TileLeaveEventOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend EventProto_TileLeaveEventOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend EventProto_TileLeaveEventOrBuilder with Eq::{equal, not_equal}

///|
pub extend EventProto_TileLeaveEventOrBuilder with Hash::{hash_combine, hash}

///|
pub extend EventProto_TileLeaveEventOrBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for EventProto_TileLeaveEventOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "EventProto_TileLeaveEventOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend EventProto_TileLeaveEventOrBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsEventProto_TileLeaveEventOrBuilder {
  fn as_event_proto_tile_leave_event_or_builder(Self) -> EventProto_TileLeaveEventOrBuilder
}

///|
pub impl IsEventProto_TileLeaveEventOrBuilder for EventProto_TileLeaveEventOrBuilder with fn as_event_proto_tile_leave_event_or_builder(
  self,
) {
  self
}

///|
pub extend EventProto_TileLeaveEventOrBuilder with IsEventProto_TileLeaveEventOrBuilder::{
  as_event_proto_tile_leave_event_or_builder,
}
