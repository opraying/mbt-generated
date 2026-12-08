///|
/// Builders for the components of a tile that can be rendered by a tile renderer.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileBuilders>
/// java: androidx.wear.tiles.TileBuilders
pub struct TileBuilders(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TileBuilders with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TileBuilders with fn from_jobject(obj) {
  TileBuilders(obj)
}

///|
pub impl @JniRuntime.JavaObject for TileBuilders with fn static_class_name() {
  Some(b"androidx/wear/tiles/TileBuilders")
}

///|
pub impl Eq for TileBuilders with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TileBuilders with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TileBuilders with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TileBuilders with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TileBuilders with Eq::{equal, not_equal}

///|
pub extend TileBuilders with Hash::{hash_combine, hash}

///|
pub extend TileBuilders with Show::{output, to_string}

///|
pub impl @debug.Debug for TileBuilders with fn to_repr(self) {
  @debug.Repr::opaque_("TileBuilders", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend TileBuilders with @debug.Debug::{to_repr}

///|
pub(open) trait IsTileBuilders {
  fn as_tile_builders(Self) -> TileBuilders
}

///|
pub impl IsTileBuilders for TileBuilders with fn as_tile_builders(self) {
  self
}

///|
pub extend TileBuilders with IsTileBuilders::{as_tile_builders}

///|
pub impl @JavaLang.IsObject for TileBuilders with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TileBuilders with @JavaLang.IsObject::{as_object}

///|
pub fn[T : @JniRuntime.JavaObject] TileBuilders::cast(obj : T) -> TileBuilders? {
  @JniRuntime.cast(obj.as_jobject())
}
