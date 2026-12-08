///|
/// java: androidx.wear.tiles.proto.EventProto$TileInteractionEventOrBuilder
/// shell: name only
pub struct EventProto_TileInteractionEventOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for EventProto_TileInteractionEventOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for EventProto_TileInteractionEventOrBuilder with fn from_jobject(
  obj,
) {
  EventProto_TileInteractionEventOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for EventProto_TileInteractionEventOrBuilder with fn static_class_name() {
  Some(b"androidx/wear/tiles/proto/EventProto$TileInteractionEventOrBuilder")
}

///|
pub impl Eq for EventProto_TileInteractionEventOrBuilder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for EventProto_TileInteractionEventOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for EventProto_TileInteractionEventOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend EventProto_TileInteractionEventOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend EventProto_TileInteractionEventOrBuilder with Eq::{equal, not_equal}

///|
pub extend EventProto_TileInteractionEventOrBuilder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend EventProto_TileInteractionEventOrBuilder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for EventProto_TileInteractionEventOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "EventProto_TileInteractionEventOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend EventProto_TileInteractionEventOrBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsEventProto_TileInteractionEventOrBuilder {
  fn as_event_proto_tile_interaction_event_or_builder(Self) -> EventProto_TileInteractionEventOrBuilder
}

///|
pub impl IsEventProto_TileInteractionEventOrBuilder for EventProto_TileInteractionEventOrBuilder with fn as_event_proto_tile_interaction_event_or_builder(
  self,
) {
  self
}

///|
pub extend EventProto_TileInteractionEventOrBuilder with IsEventProto_TileInteractionEventOrBuilder::{
  as_event_proto_tile_interaction_event_or_builder,
}
