///|
/// java: androidx.wear.tiles.proto.TileProto$Tile$Builder
/// shell: name only
pub struct TileProto_Tile_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TileProto_Tile_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TileProto_Tile_Builder with fn from_jobject(
  obj,
) {
  TileProto_Tile_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for TileProto_Tile_Builder with fn static_class_name() {
  Some(b"androidx/wear/tiles/proto/TileProto$Tile$Builder")
}

///|
pub impl Eq for TileProto_Tile_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TileProto_Tile_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TileProto_Tile_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TileProto_Tile_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TileProto_Tile_Builder with Eq::{equal, not_equal}

///|
pub extend TileProto_Tile_Builder with Hash::{hash_combine, hash}

///|
pub extend TileProto_Tile_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for TileProto_Tile_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TileProto_Tile_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TileProto_Tile_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsTileProto_Tile_Builder {
  fn as_tile_proto_tile_builder(Self) -> TileProto_Tile_Builder
}

///|
pub impl IsTileProto_Tile_Builder for TileProto_Tile_Builder with fn as_tile_proto_tile_builder(
  self,
) {
  self
}

///|
pub extend TileProto_Tile_Builder with IsTileProto_Tile_Builder::{
  as_tile_proto_tile_builder,
}

///|
pub impl IsTileProto_TileOrBuilder for TileProto_Tile_Builder with fn as_tile_proto_tile_or_builder(
  self,
) {
  TileProto_TileOrBuilder::from_jobject(self.0)
}

///|
pub extend TileProto_Tile_Builder with IsTileProto_TileOrBuilder::{
  as_tile_proto_tile_or_builder,
}
