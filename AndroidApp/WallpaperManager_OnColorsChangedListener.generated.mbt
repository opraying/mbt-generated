///|
/// Interface definition for a callback to be invoked when colors change on a wallpaper.
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/WallpaperManager.OnColorsChangedListener>
/// java: android.app.WallpaperManager$OnColorsChangedListener
pub struct WallpaperManager_OnColorsChangedListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WallpaperManager_OnColorsChangedListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WallpaperManager_OnColorsChangedListener with fn from_jobject(
  obj,
) {
  WallpaperManager_OnColorsChangedListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for WallpaperManager_OnColorsChangedListener with fn static_class_name() {
  Some(b"android/app/WallpaperManager$OnColorsChangedListener")
}

///|
pub impl Eq for WallpaperManager_OnColorsChangedListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for WallpaperManager_OnColorsChangedListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WallpaperManager_OnColorsChangedListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WallpaperManager_OnColorsChangedListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WallpaperManager_OnColorsChangedListener with Eq::{equal, not_equal}

///|
pub extend WallpaperManager_OnColorsChangedListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend WallpaperManager_OnColorsChangedListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for WallpaperManager_OnColorsChangedListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "WallpaperManager_OnColorsChangedListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WallpaperManager_OnColorsChangedListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsWallpaperManager_OnColorsChangedListener {
  fn as_wallpaper_manager_on_colors_changed_listener(Self) -> WallpaperManager_OnColorsChangedListener
}

///|
pub impl IsWallpaperManager_OnColorsChangedListener for WallpaperManager_OnColorsChangedListener with fn as_wallpaper_manager_on_colors_changed_listener(
  self,
) {
  self
}

///|
pub extend WallpaperManager_OnColorsChangedListener with IsWallpaperManager_OnColorsChangedListener::{
  as_wallpaper_manager_on_colors_changed_listener,
}

///|
pub impl @JavaLang.IsObject for WallpaperManager_OnColorsChangedListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WallpaperManager_OnColorsChangedListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_wallpaper_manager_on_colors_changed_listener__on_colors_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/WallpaperManager$OnColorsChangedListener", b"onColorsChanged", b"(Landroid/app/WallpaperColors;I)V",
  false,
)

///|
/// Called when colors change.
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/WallpaperManager.OnColorsChangedListener#onColorsChanged(android.app.WallpaperColors,%20int)>
pub fn[T : IsWallpaperColors] WallpaperManager_OnColorsChangedListener::on_colors_changed(
  self : WallpaperManager_OnColorsChangedListener,
  colors : T?,
  which : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(27)
  let held0 = match colors {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_wallpaper_colors().as_jobject()
  }
  m_wallpaper_manager_on_colors_changed_listener__on_colors_changed.invoke_void_obj_i32(
    self.0,
    held0,
    which,
  )
}

///|
pub fn WallpaperManager_OnColorsChangedListener::on_colors_changed_available() -> Bool {
  @JniRuntime.api_available(27)
}

///|
pub fn[T : @JniRuntime.JavaObject] WallpaperManager_OnColorsChangedListener::cast(
  obj : T,
) -> WallpaperManager_OnColorsChangedListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.app.WallpaperManager$OnColorsChangedListener.onColorsChanged`.
pub fn WallpaperManager_OnColorsChangedListener::implement(
  on_colors_changed : (WallpaperColors?, Int32) -> Unit raise?,
) -> WallpaperManager_OnColorsChangedListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/app/WallpaperManager$OnColorsChangedListener"],
    (__sig, __args) => {
      if __sig == "onColorsChanged(Landroid/app/WallpaperColors;I)V" &&
        __args.length() >= 2 {
        let __a0 : WallpaperColors? = match __args[0] {
          None => None
          Some(obj) => Some(WallpaperColors::from_jobject(obj))
        }
        let __a1 = @JniRuntime.unbox_int(__args[1])
        on_colors_changed(__a0, __a1)
        None
      } else {
        None
      }
    },
  )
  WallpaperManager_OnColorsChangedListener::from_jobject(__proxy)
}
