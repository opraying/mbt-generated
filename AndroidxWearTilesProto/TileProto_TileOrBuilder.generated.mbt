/// java: androidx.wear.tiles.proto.TileProto$TileOrBuilder
/// shell: name only
pub struct TileProto_TileOrBuilder(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for TileProto_TileOrBuilder with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for TileProto_TileOrBuilder with from_jobject(obj) {
  TileProto_TileOrBuilder(obj)
}

pub impl @JniRuntime.JavaObject for TileProto_TileOrBuilder with static_class_name() {
  Some(b"androidx/wear/tiles/proto/TileProto$TileOrBuilder")
}

pub impl Eq for TileProto_TileOrBuilder with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for TileProto_TileOrBuilder with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for TileProto_TileOrBuilder with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend TileProto_TileOrBuilder with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend TileProto_TileOrBuilder with Eq::{equal, not_equal}

pub extend TileProto_TileOrBuilder with Hash::{hash_combine, hash}

pub extend TileProto_TileOrBuilder with Show::{output, to_string}

pub impl @debug.Debug for TileProto_TileOrBuilder with to_repr(self) {
  @debug.Repr::opaque_("TileProto_TileOrBuilder", @debug.Repr::literal(self.0.to_string()))
}

pub extend TileProto_TileOrBuilder with @debug.Debug::{to_repr}

pub(open) trait IsTileProto_TileOrBuilder {
  as_tile_proto_tile_or_builder(Self) -> TileProto_TileOrBuilder
}

pub impl IsTileProto_TileOrBuilder for TileProto_TileOrBuilder with as_tile_proto_tile_or_builder(self) {
  self
}

pub extend TileProto_TileOrBuilder with IsTileProto_TileOrBuilder::{as_tile_proto_tile_or_builder}

