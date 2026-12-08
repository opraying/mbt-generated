///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileCallback._Parcel>
/// java: androidx.wear.tiles.TileCallback$_Parcel
pub struct TileCallback__Parcel(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TileCallback__Parcel with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TileCallback__Parcel with fn from_jobject(
  obj,
) {
  TileCallback__Parcel(obj)
}

///|
pub impl @JniRuntime.JavaObject for TileCallback__Parcel with fn static_class_name() {
  Some(b"androidx/wear/tiles/TileCallback$_Parcel")
}

///|
pub impl Eq for TileCallback__Parcel with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TileCallback__Parcel with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TileCallback__Parcel with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TileCallback__Parcel with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TileCallback__Parcel with Eq::{equal, not_equal}

///|
pub extend TileCallback__Parcel with Hash::{hash_combine, hash}

///|
pub extend TileCallback__Parcel with Show::{output, to_string}

///|
pub impl @debug.Debug for TileCallback__Parcel with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TileCallback__Parcel",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TileCallback__Parcel with @debug.Debug::{to_repr}

///|
pub(open) trait IsTileCallback__Parcel {
  fn as_tile_callback_parcel(Self) -> TileCallback__Parcel
}

///|
pub impl IsTileCallback__Parcel for TileCallback__Parcel with fn as_tile_callback_parcel(
  self,
) {
  self
}

///|
pub extend TileCallback__Parcel with IsTileCallback__Parcel::{
  as_tile_callback_parcel,
}

///|
pub impl @JavaLang.IsObject for TileCallback__Parcel with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TileCallback__Parcel with @JavaLang.IsObject::{as_object}

///|
let m_tile_callback_parcel__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/TileCallback$_Parcel", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileCallback._Parcel#_Parcel()>
pub fn TileCallback__Parcel::new() -> TileCallback__Parcel {
  let made = m_tile_callback_parcel__new.invoke_new_0()
  match made {
    Some(obj) => TileCallback__Parcel::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TileCallback__Parcel::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TileCallback__Parcel::cast(
  obj : T,
) -> TileCallback__Parcel? {
  @JniRuntime.cast(obj.as_jobject())
}
