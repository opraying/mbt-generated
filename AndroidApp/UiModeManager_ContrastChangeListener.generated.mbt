///|
/// Listener for the UI contrast.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/UiModeManager.ContrastChangeListener>
/// java: android.app.UiModeManager$ContrastChangeListener
pub struct UiModeManager_ContrastChangeListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for UiModeManager_ContrastChangeListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UiModeManager_ContrastChangeListener with fn from_jobject(
  obj,
) {
  UiModeManager_ContrastChangeListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for UiModeManager_ContrastChangeListener with fn static_class_name() {
  Some(b"android/app/UiModeManager$ContrastChangeListener")
}

///|
pub impl Eq for UiModeManager_ContrastChangeListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for UiModeManager_ContrastChangeListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UiModeManager_ContrastChangeListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UiModeManager_ContrastChangeListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UiModeManager_ContrastChangeListener with Eq::{equal, not_equal}

///|
pub extend UiModeManager_ContrastChangeListener with Hash::{hash_combine, hash}

///|
pub extend UiModeManager_ContrastChangeListener with Show::{output, to_string}

///|
pub impl @debug.Debug for UiModeManager_ContrastChangeListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "UiModeManager_ContrastChangeListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend UiModeManager_ContrastChangeListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsUiModeManager_ContrastChangeListener {
  fn as_ui_mode_manager_contrast_change_listener(Self) -> UiModeManager_ContrastChangeListener
}

///|
pub impl IsUiModeManager_ContrastChangeListener for UiModeManager_ContrastChangeListener with fn as_ui_mode_manager_contrast_change_listener(
  self,
) {
  self
}

///|
pub extend UiModeManager_ContrastChangeListener with IsUiModeManager_ContrastChangeListener::{
  as_ui_mode_manager_contrast_change_listener,
}

///|
pub impl @JavaLang.IsObject for UiModeManager_ContrastChangeListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend UiModeManager_ContrastChangeListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_ui_mode_manager_contrast_change_listener__on_contrast_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/UiModeManager$ContrastChangeListener", b"onContrastChanged", b"(F)V",
  false,
)

///|
/// Called when the color contrast enabled state changes.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/UiModeManager.ContrastChangeListener#onContrastChanged(float)>
pub fn UiModeManager_ContrastChangeListener::on_contrast_changed(
  self : UiModeManager_ContrastChangeListener,
  contrast : Float,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_ui_mode_manager_contrast_change_listener__on_contrast_changed.invoke_void_f32(
    self.0,
    contrast,
  )
}

///|
pub fn UiModeManager_ContrastChangeListener::on_contrast_changed_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] UiModeManager_ContrastChangeListener::cast(
  obj : T,
) -> UiModeManager_ContrastChangeListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.app.UiModeManager$ContrastChangeListener.onContrastChanged`.
pub fn UiModeManager_ContrastChangeListener::implement(
  on_contrast_changed : (Float) -> Unit raise?,
) -> UiModeManager_ContrastChangeListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/app/UiModeManager$ContrastChangeListener"],
    (__sig, __args) => {
      if __sig == "onContrastChanged(F)V" && __args.length() >= 1 {
        let __a0 = @JniRuntime.unbox_float(__args[0])
        on_contrast_changed(__a0)
        None
      } else {
        None
      }
    },
  )
  UiModeManager_ContrastChangeListener::from_jobject(__proxy)
}
