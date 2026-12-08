///|
/// Utility class with the current version of the Tile schema in use.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileBuilders.Version>
/// java: androidx.wear.tiles.TileBuilders$Version
pub struct TileBuilders_Version(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TileBuilders_Version with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TileBuilders_Version with fn from_jobject(
  obj,
) {
  TileBuilders_Version(obj)
}

///|
pub impl @JniRuntime.JavaObject for TileBuilders_Version with fn static_class_name() {
  Some(b"androidx/wear/tiles/TileBuilders$Version")
}

///|
pub impl Eq for TileBuilders_Version with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TileBuilders_Version with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TileBuilders_Version with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TileBuilders_Version with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TileBuilders_Version with Eq::{equal, not_equal}

///|
pub extend TileBuilders_Version with Hash::{hash_combine, hash}

///|
pub extend TileBuilders_Version with Show::{output, to_string}

///|
pub impl @debug.Debug for TileBuilders_Version with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TileBuilders_Version",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TileBuilders_Version with @debug.Debug::{to_repr}

///|
pub(open) trait IsTileBuilders_Version {
  fn as_tile_builders_version(Self) -> TileBuilders_Version
}

///|
pub impl IsTileBuilders_Version for TileBuilders_Version with fn as_tile_builders_version(
  self,
) {
  self
}

///|
pub extend TileBuilders_Version with IsTileBuilders_Version::{
  as_tile_builders_version,
}

///|
pub impl @JavaLang.IsObject for TileBuilders_Version with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TileBuilders_Version with @JavaLang.IsObject::{as_object}

///|
let f_tile_builders_version__current : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/tiles/TileBuilders$Version", b"CURRENT", b"Landroidx/wear/protolayout/expression/proto/VersionProto$VersionInfo;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileBuilders.Version#CURRENT>
pub fn TileBuilders_Version::get_current() -> @AndroidxWearProtolayoutExpressionProto.VersionProto_VersionInfo? {
  match f_tile_builders_version__current.get_static_obj() {
    None => None
    Some(obj) =>
      Some(
        @AndroidxWearProtolayoutExpressionProto.VersionProto_VersionInfo::from_jobject(
          obj,
        ),
      )
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TileBuilders_Version::cast(
  obj : T,
) -> TileBuilders_Version? {
  @JniRuntime.cast(obj.as_jobject())
}
