///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileCallback.Default>
/// java: androidx.wear.tiles.TileCallback$Default
pub struct TileCallback_Default(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TileCallback_Default with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TileCallback_Default with fn from_jobject(
  obj,
) {
  TileCallback_Default(obj)
}

///|
pub impl @JniRuntime.JavaObject for TileCallback_Default with fn static_class_name() {
  Some(b"androidx/wear/tiles/TileCallback$Default")
}

///|
pub impl Eq for TileCallback_Default with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TileCallback_Default with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TileCallback_Default with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TileCallback_Default with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TileCallback_Default with Eq::{equal, not_equal}

///|
pub extend TileCallback_Default with Hash::{hash_combine, hash}

///|
pub extend TileCallback_Default with Show::{output, to_string}

///|
pub impl @debug.Debug for TileCallback_Default with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TileCallback_Default",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TileCallback_Default with @debug.Debug::{to_repr}

///|
pub(open) trait IsTileCallback_Default {
  fn as_tile_callback_default(Self) -> TileCallback_Default
}

///|
pub impl IsTileCallback_Default for TileCallback_Default with fn as_tile_callback_default(
  self,
) {
  self
}

///|
pub extend TileCallback_Default with IsTileCallback_Default::{
  as_tile_callback_default,
}

///|
pub impl @AndroidOs.IsIInterface for TileCallback_Default with fn as_i_interface(
  self,
) {
  @AndroidOs.IInterface::from_jobject(self.0)
}

///|
pub extend TileCallback_Default with @AndroidOs.IsIInterface::{as_i_interface}

///|
pub impl IsTileCallback for TileCallback_Default with fn as_tile_callback(self) {
  TileCallback::from_jobject(self.0)
}

///|
pub extend TileCallback_Default with IsTileCallback::{as_tile_callback}

///|
pub impl @JavaLang.IsObject for TileCallback_Default with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TileCallback_Default with @JavaLang.IsObject::{as_object}

///|
let m_tile_callback_default__as_binder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/TileCallback$Default", b"asBinder", b"()Landroid/os/IBinder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileCallback.Default#asBinder()>
pub fn TileCallback_Default::as_binder(
  self : TileCallback_Default,
) -> @AndroidOs.IBinder? {
  let value = m_tile_callback_default__as_binder.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.IBinder::from_jobject(obj))
  }
}

///|
let m_tile_callback_default__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/TileCallback$Default", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileCallback.Default#Default()>
pub fn TileCallback_Default::new() -> TileCallback_Default {
  let made = m_tile_callback_default__new.invoke_new_0()
  match made {
    Some(obj) => TileCallback_Default::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TileCallback_Default::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_tile_callback_default__update_tile_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/TileCallback$Default", b"updateTileData", b"(Landroidx/wear/tiles/TileData;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileCallback.Default#updateTileData(androidx.wear.tiles.TileData)>
pub fn[T : IsTileData] TileCallback_Default::update_tile_data(
  self : TileCallback_Default,
  tile_data : T,
) -> Unit raise @JniRuntime.JniError {
  m_tile_callback_default__update_tile_data.invoke_void_obj(
    self.0,
    tile_data.as_tile_data().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
pub fn[T : @JniRuntime.JavaObject] TileCallback_Default::cast(
  obj : T,
) -> TileCallback_Default? {
  @JniRuntime.cast(obj.as_jobject())
}
