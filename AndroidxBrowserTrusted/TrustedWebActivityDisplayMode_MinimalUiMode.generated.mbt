///|
/// Minimal UI Mode: Hides away most controls that aren't essential for navigation like Back or Reload, and hides the toolbar if possible.
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityDisplayMode.MinimalUiMode>
/// java: androidx.browser.trusted.TrustedWebActivityDisplayMode$MinimalUiMode
pub struct TrustedWebActivityDisplayMode_MinimalUiMode(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TrustedWebActivityDisplayMode_MinimalUiMode with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TrustedWebActivityDisplayMode_MinimalUiMode with fn from_jobject(
  obj,
) {
  TrustedWebActivityDisplayMode_MinimalUiMode(obj)
}

///|
pub impl @JniRuntime.JavaObject for TrustedWebActivityDisplayMode_MinimalUiMode with fn static_class_name() {
  Some(b"androidx/browser/trusted/TrustedWebActivityDisplayMode$MinimalUiMode")
}

///|
pub impl Eq for TrustedWebActivityDisplayMode_MinimalUiMode with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for TrustedWebActivityDisplayMode_MinimalUiMode with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TrustedWebActivityDisplayMode_MinimalUiMode with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TrustedWebActivityDisplayMode_MinimalUiMode with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TrustedWebActivityDisplayMode_MinimalUiMode with Eq::{
  equal,
  not_equal,
}

///|
pub extend TrustedWebActivityDisplayMode_MinimalUiMode with Hash::{
  hash_combine,
  hash,
}

///|
pub extend TrustedWebActivityDisplayMode_MinimalUiMode with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for TrustedWebActivityDisplayMode_MinimalUiMode with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "TrustedWebActivityDisplayMode_MinimalUiMode",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TrustedWebActivityDisplayMode_MinimalUiMode with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsTrustedWebActivityDisplayMode_MinimalUiMode {
  fn as_trusted_web_activity_display_mode_minimal_ui_mode(Self) -> TrustedWebActivityDisplayMode_MinimalUiMode
}

///|
pub impl IsTrustedWebActivityDisplayMode_MinimalUiMode for TrustedWebActivityDisplayMode_MinimalUiMode with fn as_trusted_web_activity_display_mode_minimal_ui_mode(
  self,
) {
  self
}

///|
pub extend TrustedWebActivityDisplayMode_MinimalUiMode with IsTrustedWebActivityDisplayMode_MinimalUiMode::{
  as_trusted_web_activity_display_mode_minimal_ui_mode,
}

///|
pub impl IsTrustedWebActivityDisplayMode for TrustedWebActivityDisplayMode_MinimalUiMode with fn as_trusted_web_activity_display_mode(
  self,
) {
  TrustedWebActivityDisplayMode::from_jobject(self.0)
}

///|
pub extend TrustedWebActivityDisplayMode_MinimalUiMode with IsTrustedWebActivityDisplayMode::{
  as_trusted_web_activity_display_mode,
}

///|
pub impl @JavaLang.IsObject for TrustedWebActivityDisplayMode_MinimalUiMode with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TrustedWebActivityDisplayMode_MinimalUiMode with @JavaLang.IsObject::{
  as_object,
}

///|
let m_trusted_web_activity_display_mode_minimal_ui_mode__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/trusted/TrustedWebActivityDisplayMode$MinimalUiMode", b"<init>",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityDisplayMode.MinimalUiMode#MinimalUiMode()>
pub fn TrustedWebActivityDisplayMode_MinimalUiMode::new() -> TrustedWebActivityDisplayMode_MinimalUiMode {
  let made = m_trusted_web_activity_display_mode_minimal_ui_mode__new.invoke_new_0()
  match made {
    Some(obj) => TrustedWebActivityDisplayMode_MinimalUiMode::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TrustedWebActivityDisplayMode_MinimalUiMode::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_trusted_web_activity_display_mode_minimal_ui_mode__to_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/trusted/TrustedWebActivityDisplayMode$MinimalUiMode", b"toBundle",
  b"()Landroid/os/Bundle;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityDisplayMode.MinimalUiMode#toBundle()>
pub fn TrustedWebActivityDisplayMode_MinimalUiMode::to_bundle(
  self : TrustedWebActivityDisplayMode_MinimalUiMode,
) -> @AndroidOs.Bundle {
  let value = m_trusted_web_activity_display_mode_minimal_ui_mode__to_bundle.invoke_obj_0(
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
pub fn[T : @JniRuntime.JavaObject] TrustedWebActivityDisplayMode_MinimalUiMode::cast(
  obj : T,
) -> TrustedWebActivityDisplayMode_MinimalUiMode? {
  @JniRuntime.cast(obj.as_jobject())
}
