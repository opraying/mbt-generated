/// java: androidx.wear.tiles.proto.EventProto$TileAddEventOrBuilder
/// shell: name only
pub struct EventProto_TileAddEventOrBuilder(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for EventProto_TileAddEventOrBuilder with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for EventProto_TileAddEventOrBuilder with from_jobject(obj) {
  EventProto_TileAddEventOrBuilder(obj)
}

pub impl @JniRuntime.JavaObject for EventProto_TileAddEventOrBuilder with static_class_name() {
  Some(b"androidx/wear/tiles/proto/EventProto$TileAddEventOrBuilder")
}

pub impl Eq for EventProto_TileAddEventOrBuilder with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for EventProto_TileAddEventOrBuilder with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for EventProto_TileAddEventOrBuilder with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend EventProto_TileAddEventOrBuilder with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend EventProto_TileAddEventOrBuilder with Eq::{equal, not_equal}

pub extend EventProto_TileAddEventOrBuilder with Hash::{hash_combine, hash}

pub extend EventProto_TileAddEventOrBuilder with Show::{output, to_string}

pub impl @debug.Debug for EventProto_TileAddEventOrBuilder with to_repr(self) {
  @debug.Repr::opaque_("EventProto_TileAddEventOrBuilder", @debug.Repr::literal(self.0.to_string()))
}

pub extend EventProto_TileAddEventOrBuilder with @debug.Debug::{to_repr}

pub(open) trait IsEventProto_TileAddEventOrBuilder {
  as_event_proto_tile_add_event_or_builder(Self) -> EventProto_TileAddEventOrBuilder
}

pub impl IsEventProto_TileAddEventOrBuilder for EventProto_TileAddEventOrBuilder with as_event_proto_tile_add_event_or_builder(self) {
  self
}

pub extend EventProto_TileAddEventOrBuilder with IsEventProto_TileAddEventOrBuilder::{as_event_proto_tile_add_event_or_builder}

