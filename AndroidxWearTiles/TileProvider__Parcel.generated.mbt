///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileProvider._Parcel>
/// java: androidx.wear.tiles.TileProvider$_Parcel
pub struct TileProvider__Parcel(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TileProvider__Parcel with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TileProvider__Parcel with fn from_jobject(
  obj,
) {
  TileProvider__Parcel(obj)
}

///|
pub impl @JniRuntime.JavaObject for TileProvider__Parcel with fn static_class_name() {
  Some(b"androidx/wear/tiles/TileProvider$_Parcel")
}

///|
pub impl Eq for TileProvider__Parcel with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TileProvider__Parcel with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TileProvider__Parcel with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TileProvider__Parcel with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TileProvider__Parcel with Eq::{equal, not_equal}

///|
pub extend TileProvider__Parcel with Hash::{hash_combine, hash}

///|
pub extend TileProvider__Parcel with Show::{output, to_string}

///|
pub impl @debug.Debug for TileProvider__Parcel with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TileProvider__Parcel",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TileProvider__Parcel with @debug.Debug::{to_repr}

///|
pub(open) trait IsTileProvider__Parcel {
  fn as_tile_provider_parcel(Self) -> TileProvider__Parcel
}

///|
pub impl IsTileProvider__Parcel for TileProvider__Parcel with fn as_tile_provider_parcel(
  self,
) {
  self
}

///|
pub extend TileProvider__Parcel with IsTileProvider__Parcel::{
  as_tile_provider_parcel,
}

///|
pub impl @JavaLang.IsObject for TileProvider__Parcel with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TileProvider__Parcel with @JavaLang.IsObject::{as_object}

///|
let m_tile_provider_parcel__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/TileProvider$_Parcel", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileProvider._Parcel#_Parcel()>
pub fn TileProvider__Parcel::new() -> TileProvider__Parcel {
  let made = m_tile_provider_parcel__new.invoke_new_0()
  match made {
    Some(obj) => TileProvider__Parcel::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TileProvider__Parcel::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TileProvider__Parcel::cast(
  obj : T,
) -> TileProvider__Parcel? {
  @JniRuntime.cast(obj.as_jobject())
}
