///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileCallback>
/// java: androidx.wear.tiles.TileCallback
pub struct TileCallback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TileCallback with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TileCallback with fn from_jobject(obj) {
  TileCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for TileCallback with fn static_class_name() {
  Some(b"androidx/wear/tiles/TileCallback")
}

///|
pub impl Eq for TileCallback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TileCallback with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TileCallback with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TileCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TileCallback with Eq::{equal, not_equal}

///|
pub extend TileCallback with Hash::{hash_combine, hash}

///|
pub extend TileCallback with Show::{output, to_string}

///|
pub impl @debug.Debug for TileCallback with fn to_repr(self) {
  @debug.Repr::opaque_("TileCallback", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend TileCallback with @debug.Debug::{to_repr}

///|
pub(open) trait IsTileCallback {
  fn as_tile_callback(Self) -> TileCallback
}

///|
pub impl IsTileCallback for TileCallback with fn as_tile_callback(self) {
  self
}

///|
pub extend TileCallback with IsTileCallback::{as_tile_callback}

///|
pub impl @AndroidOs.IsIInterface for TileCallback with fn as_i_interface(self) {
  @AndroidOs.IInterface::from_jobject(self.0)
}

///|
pub extend TileCallback with @AndroidOs.IsIInterface::{as_i_interface}

///|
pub impl @JavaLang.IsObject for TileCallback with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TileCallback with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileCallback#DESCRIPTOR>
pub const TileCallback_DESCRIPTOR : String = "androidx.wear.tiles.TileCallback"

///|
let m_tile_callback__update_tile_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/TileCallback", b"updateTileData", b"(Landroidx/wear/tiles/TileData;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileCallback#updateTileData(androidx.wear.tiles.TileData)>
pub fn[T : IsTileData] TileCallback::update_tile_data(
  self : TileCallback,
  tileData : T,
) -> Unit raise @JniRuntime.JniError {
  m_tile_callback__update_tile_data.invoke_void_obj(
    self.0,
    tileData.as_tile_data().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
pub fn[T : @JniRuntime.JavaObject] TileCallback::cast(obj : T) -> TileCallback? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Retrieve the Binder object associated with this interface.
/// Docs: <https://developer.android.com/reference/android/os/IInterface#asBinder()>
pub fn TileCallback::as_binder(self : TileCallback) -> @AndroidOs.IBinder? {
  self.as_i_interface().as_binder()
}

///|
/// Proxy implementing `androidx.wear.tiles.TileCallback`.
pub fn TileCallback::implement(
  update_tile_data? : (TileData?) -> Unit raise?,
  as_binder? : () -> @AndroidOs.IBinder? raise?,
) -> TileCallback raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/wear/tiles/TileCallback"],
    (__sig, __args) => {
      if __sig == "updateTileData(Landroidx/wear/tiles/TileData;)V" &&
        __args.length() >= 1 {
        match update_tile_data {
          None => None
          Some(__cb) => {
            let __a0 : TileData? = match __args[0] {
              None => None
              Some(obj) => Some(TileData::from_jobject(obj))
            }
            __cb(__a0)
            None
          }
        }
      } else if __sig == "asBinder()Landroid/os/IBinder;" {
        match as_binder {
          None => None
          Some(__cb) =>
            match __cb() {
              None => None
              Some(__v) => Some(__v.as_jobject())
            }
        }
      } else {
        None
      }
    },
  )
  TileCallback::from_jobject(__proxy)
}
