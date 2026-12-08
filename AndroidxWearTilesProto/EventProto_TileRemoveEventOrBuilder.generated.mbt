///|
/// java: androidx.wear.tiles.proto.EventProto$TileRemoveEventOrBuilder
/// shell: name only
pub struct EventProto_TileRemoveEventOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for EventProto_TileRemoveEventOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for EventProto_TileRemoveEventOrBuilder with fn from_jobject(
  obj,
) {
  EventProto_TileRemoveEventOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for EventProto_TileRemoveEventOrBuilder with fn static_class_name() {
  Some(b"androidx/wear/tiles/proto/EventProto$TileRemoveEventOrBuilder")
}

///|
pub impl Eq for EventProto_TileRemoveEventOrBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for EventProto_TileRemoveEventOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for EventProto_TileRemoveEventOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend EventProto_TileRemoveEventOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend EventProto_TileRemoveEventOrBuilder with Eq::{equal, not_equal}

///|
pub extend EventProto_TileRemoveEventOrBuilder with Hash::{hash_combine, hash}

///|
pub extend EventProto_TileRemoveEventOrBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for EventProto_TileRemoveEventOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "EventProto_TileRemoveEventOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend EventProto_TileRemoveEventOrBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsEventProto_TileRemoveEventOrBuilder {
  fn as_event_proto_tile_remove_event_or_builder(Self) -> EventProto_TileRemoveEventOrBuilder
}

///|
pub impl IsEventProto_TileRemoveEventOrBuilder for EventProto_TileRemoveEventOrBuilder with fn as_event_proto_tile_remove_event_or_builder(
  self,
) {
  self
}

///|
pub extend EventProto_TileRemoveEventOrBuilder with IsEventProto_TileRemoveEventOrBuilder::{
  as_event_proto_tile_remove_event_or_builder,
}
