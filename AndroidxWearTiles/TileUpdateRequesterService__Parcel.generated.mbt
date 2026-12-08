///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileUpdateRequesterService._Parcel>
/// java: androidx.wear.tiles.TileUpdateRequesterService$_Parcel
pub struct TileUpdateRequesterService__Parcel(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TileUpdateRequesterService__Parcel with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TileUpdateRequesterService__Parcel with fn from_jobject(
  obj,
) {
  TileUpdateRequesterService__Parcel(obj)
}

///|
pub impl @JniRuntime.JavaObject for TileUpdateRequesterService__Parcel with fn static_class_name() {
  Some(b"androidx/wear/tiles/TileUpdateRequesterService$_Parcel")
}

///|
pub impl Eq for TileUpdateRequesterService__Parcel with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TileUpdateRequesterService__Parcel with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TileUpdateRequesterService__Parcel with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TileUpdateRequesterService__Parcel with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TileUpdateRequesterService__Parcel with Eq::{equal, not_equal}

///|
pub extend TileUpdateRequesterService__Parcel with Hash::{hash_combine, hash}

///|
pub extend TileUpdateRequesterService__Parcel with Show::{output, to_string}

///|
pub impl @debug.Debug for TileUpdateRequesterService__Parcel with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "TileUpdateRequesterService__Parcel",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TileUpdateRequesterService__Parcel with @debug.Debug::{to_repr}

///|
pub(open) trait IsTileUpdateRequesterService__Parcel {
  fn as_tile_update_requester_service_parcel(Self) -> TileUpdateRequesterService__Parcel
}

///|
pub impl IsTileUpdateRequesterService__Parcel for TileUpdateRequesterService__Parcel with fn as_tile_update_requester_service_parcel(
  self,
) {
  self
}

///|
pub extend TileUpdateRequesterService__Parcel with IsTileUpdateRequesterService__Parcel::{
  as_tile_update_requester_service_parcel,
}

///|
pub impl @JavaLang.IsObject for TileUpdateRequesterService__Parcel with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TileUpdateRequesterService__Parcel with @JavaLang.IsObject::{
  as_object,
}

///|
let m_tile_update_requester_service_parcel__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/TileUpdateRequesterService$_Parcel", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileUpdateRequesterService._Parcel#_Parcel()>
pub fn TileUpdateRequesterService__Parcel::new() -> TileUpdateRequesterService__Parcel {
  let made = m_tile_update_requester_service_parcel__new.invoke_new_0()
  match made {
    Some(obj) => TileUpdateRequesterService__Parcel::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TileUpdateRequesterService__Parcel::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TileUpdateRequesterService__Parcel::cast(
  obj : T,
) -> TileUpdateRequesterService__Parcel? {
  @JniRuntime.cast(obj.as_jobject())
}
