///|
/// Window controls overlay mode: Experimental display mode where the entire window surface is be available for the app's web content.
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityDisplayMode.WindowControlsOverlayMode>
/// java: androidx.browser.trusted.TrustedWebActivityDisplayMode$WindowControlsOverlayMode
pub struct TrustedWebActivityDisplayMode_WindowControlsOverlayMode(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for TrustedWebActivityDisplayMode_WindowControlsOverlayMode with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TrustedWebActivityDisplayMode_WindowControlsOverlayMode with fn from_jobject(
  obj,
) {
  TrustedWebActivityDisplayMode_WindowControlsOverlayMode(obj)
}

///|
pub impl @JniRuntime.JavaObject for TrustedWebActivityDisplayMode_WindowControlsOverlayMode with fn static_class_name() {
  Some(
    b"androidx/browser/trusted/TrustedWebActivityDisplayMode$WindowControlsOverlayMode",
  )
}

///|
pub impl Eq for TrustedWebActivityDisplayMode_WindowControlsOverlayMode with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for TrustedWebActivityDisplayMode_WindowControlsOverlayMode with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TrustedWebActivityDisplayMode_WindowControlsOverlayMode with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TrustedWebActivityDisplayMode_WindowControlsOverlayMode with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TrustedWebActivityDisplayMode_WindowControlsOverlayMode with Eq::{
  equal,
  not_equal,
}

///|
pub extend TrustedWebActivityDisplayMode_WindowControlsOverlayMode with Hash::{
  hash_combine,
  hash,
}

///|
pub extend TrustedWebActivityDisplayMode_WindowControlsOverlayMode with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for TrustedWebActivityDisplayMode_WindowControlsOverlayMode with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "TrustedWebActivityDisplayMode_WindowControlsOverlayMode",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TrustedWebActivityDisplayMode_WindowControlsOverlayMode with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsTrustedWebActivityDisplayMode_WindowControlsOverlayMode {
  fn as_trusted_web_activity_display_mode_window_controls_overlay_mode(Self) -> TrustedWebActivityDisplayMode_WindowControlsOverlayMode
}

///|
pub impl IsTrustedWebActivityDisplayMode_WindowControlsOverlayMode for TrustedWebActivityDisplayMode_WindowControlsOverlayMode with fn as_trusted_web_activity_display_mode_window_controls_overlay_mode(
  self,
) {
  self
}

///|
pub extend TrustedWebActivityDisplayMode_WindowControlsOverlayMode with IsTrustedWebActivityDisplayMode_WindowControlsOverlayMode::{
  as_trusted_web_activity_display_mode_window_controls_overlay_mode,
}

///|
pub impl IsTrustedWebActivityDisplayMode for TrustedWebActivityDisplayMode_WindowControlsOverlayMode with fn as_trusted_web_activity_display_mode(
  self,
) {
  TrustedWebActivityDisplayMode::from_jobject(self.0)
}

///|
pub extend TrustedWebActivityDisplayMode_WindowControlsOverlayMode with IsTrustedWebActivityDisplayMode::{
  as_trusted_web_activity_display_mode,
}

///|
pub impl @JavaLang.IsObject for TrustedWebActivityDisplayMode_WindowControlsOverlayMode with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TrustedWebActivityDisplayMode_WindowControlsOverlayMode with @JavaLang.IsObject::{
  as_object,
}

///|
let m_trusted_web_activity_display_mode_window_controls_overlay_mode__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/trusted/TrustedWebActivityDisplayMode$WindowControlsOverlayMode",
  b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityDisplayMode.WindowControlsOverlayMode#WindowControlsOverlayMode()>
pub fn TrustedWebActivityDisplayMode_WindowControlsOverlayMode::new() -> TrustedWebActivityDisplayMode_WindowControlsOverlayMode {
  let made = m_trusted_web_activity_display_mode_window_controls_overlay_mode__new.invoke_new_0()
  match made {
    Some(obj) =>
      TrustedWebActivityDisplayMode_WindowControlsOverlayMode::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TrustedWebActivityDisplayMode_WindowControlsOverlayMode::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_trusted_web_activity_display_mode_window_controls_overlay_mode__to_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/trusted/TrustedWebActivityDisplayMode$WindowControlsOverlayMode",
  b"toBundle", b"()Landroid/os/Bundle;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityDisplayMode.WindowControlsOverlayMode#toBundle()>
pub fn TrustedWebActivityDisplayMode_WindowControlsOverlayMode::to_bundle(
  self : TrustedWebActivityDisplayMode_WindowControlsOverlayMode,
) -> @AndroidOs.Bundle {
  let value = m_trusted_web_activity_display_mode_window_controls_overlay_mode__to_bundle.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Bundle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Bundle::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TrustedWebActivityDisplayMode_WindowControlsOverlayMode::cast(
  obj : T,
) -> TrustedWebActivityDisplayMode_WindowControlsOverlayMode? {
  @JniRuntime.cast(obj.as_jobject())
}
