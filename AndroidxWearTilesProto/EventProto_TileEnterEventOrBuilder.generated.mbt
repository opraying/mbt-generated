///|
/// java: androidx.wear.tiles.proto.EventProto$TileEnterEventOrBuilder
/// shell: name only
pub struct EventProto_TileEnterEventOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for EventProto_TileEnterEventOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for EventProto_TileEnterEventOrBuilder with fn from_jobject(
  obj,
) {
  EventProto_TileEnterEventOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for EventProto_TileEnterEventOrBuilder with fn static_class_name() {
  Some(b"androidx/wear/tiles/proto/EventProto$TileEnterEventOrBuilder")
}

///|
pub impl Eq for EventProto_TileEnterEventOrBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for EventProto_TileEnterEventOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for EventProto_TileEnterEventOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend EventProto_TileEnterEventOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend EventProto_TileEnterEventOrBuilder with Eq::{equal, not_equal}

///|
pub extend EventProto_TileEnterEventOrBuilder with Hash::{hash_combine, hash}

///|
pub extend EventProto_TileEnterEventOrBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for EventProto_TileEnterEventOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "EventProto_TileEnterEventOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend EventProto_TileEnterEventOrBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsEventProto_TileEnterEventOrBuilder {
  fn as_event_proto_tile_enter_event_or_builder(Self) -> EventProto_TileEnterEventOrBuilder
}

///|
pub impl IsEventProto_TileEnterEventOrBuilder for EventProto_TileEnterEventOrBuilder with fn as_event_proto_tile_enter_event_or_builder(
  self,
) {
  self
}

///|
pub extend EventProto_TileEnterEventOrBuilder with IsEventProto_TileEnterEventOrBuilder::{
  as_event_proto_tile_enter_event_or_builder,
}
