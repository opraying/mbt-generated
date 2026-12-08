///|
/// java: androidx.wear.tiles.proto.TileProto$Tile
/// shell: name only
pub struct TileProto_Tile(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TileProto_Tile with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TileProto_Tile with fn from_jobject(obj) {
  TileProto_Tile(obj)
}

///|
pub impl @JniRuntime.JavaObject for TileProto_Tile with fn static_class_name() {
  Some(b"androidx/wear/tiles/proto/TileProto$Tile")
}

///|
pub impl Eq for TileProto_Tile with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TileProto_Tile with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TileProto_Tile with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TileProto_Tile with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TileProto_Tile with Eq::{equal, not_equal}

///|
pub extend TileProto_Tile with Hash::{hash_combine, hash}

///|
pub extend TileProto_Tile with Show::{output, to_string}

///|
pub impl @debug.Debug for TileProto_Tile with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TileProto_Tile",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TileProto_Tile with @debug.Debug::{to_repr}

///|
pub(open) trait IsTileProto_Tile {
  fn as_tile_proto_tile(Self) -> TileProto_Tile
}

///|
pub impl IsTileProto_Tile for TileProto_Tile with fn as_tile_proto_tile(self) {
  self
}

///|
pub extend TileProto_Tile with IsTileProto_Tile::{as_tile_proto_tile}

///|
pub impl IsTileProto_TileOrBuilder for TileProto_Tile with fn as_tile_proto_tile_or_builder(
  self,
) {
  TileProto_TileOrBuilder::from_jobject(self.0)
}

///|
pub extend TileProto_Tile with IsTileProto_TileOrBuilder::{
  as_tile_proto_tile_or_builder,
}
