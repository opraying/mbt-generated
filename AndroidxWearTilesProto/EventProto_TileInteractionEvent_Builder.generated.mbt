///|
/// java: androidx.wear.tiles.proto.EventProto$TileInteractionEvent$Builder
/// shell: name only
pub struct EventProto_TileInteractionEvent_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for EventProto_TileInteractionEvent_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for EventProto_TileInteractionEvent_Builder with fn from_jobject(
  obj,
) {
  EventProto_TileInteractionEvent_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for EventProto_TileInteractionEvent_Builder with fn static_class_name() {
  Some(b"androidx/wear/tiles/proto/EventProto$TileInteractionEvent$Builder")
}

///|
pub impl Eq for EventProto_TileInteractionEvent_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for EventProto_TileInteractionEvent_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for EventProto_TileInteractionEvent_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend EventProto_TileInteractionEvent_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend EventProto_TileInteractionEvent_Builder with Eq::{equal, not_equal}

///|
pub extend EventProto_TileInteractionEvent_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend EventProto_TileInteractionEvent_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for EventProto_TileInteractionEvent_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "EventProto_TileInteractionEvent_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend EventProto_TileInteractionEvent_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsEventProto_TileInteractionEvent_Builder {
  fn as_event_proto_tile_interaction_event_builder(Self) -> EventProto_TileInteractionEvent_Builder
}

///|
pub impl IsEventProto_TileInteractionEvent_Builder for EventProto_TileInteractionEvent_Builder with fn as_event_proto_tile_interaction_event_builder(
  self,
) {
  self
}

///|
pub extend EventProto_TileInteractionEvent_Builder with IsEventProto_TileInteractionEvent_Builder::{
  as_event_proto_tile_interaction_event_builder,
}

///|
pub impl IsEventProto_TileInteractionEventOrBuilder for EventProto_TileInteractionEvent_Builder with fn as_event_proto_tile_interaction_event_or_builder(
  self,
) {
  EventProto_TileInteractionEventOrBuilder::from_jobject(self.0)
}

///|
pub extend EventProto_TileInteractionEvent_Builder with IsEventProto_TileInteractionEventOrBuilder::{
  as_event_proto_tile_interaction_event_or_builder,
}
