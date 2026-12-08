///|
/// Browser Mode: Lets the browser determine the display mode - this may be a Trusted Web Activity or a browser tab.
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityDisplayMode.BrowserMode>
/// java: androidx.browser.trusted.TrustedWebActivityDisplayMode$BrowserMode
pub struct TrustedWebActivityDisplayMode_BrowserMode(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TrustedWebActivityDisplayMode_BrowserMode with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TrustedWebActivityDisplayMode_BrowserMode with fn from_jobject(
  obj,
) {
  TrustedWebActivityDisplayMode_BrowserMode(obj)
}

///|
pub impl @JniRuntime.JavaObject for TrustedWebActivityDisplayMode_BrowserMode with fn static_class_name() {
  Some(b"androidx/browser/trusted/TrustedWebActivityDisplayMode$BrowserMode")
}

///|
pub impl Eq for TrustedWebActivityDisplayMode_BrowserMode with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for TrustedWebActivityDisplayMode_BrowserMode with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TrustedWebActivityDisplayMode_BrowserMode with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TrustedWebActivityDisplayMode_BrowserMode with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TrustedWebActivityDisplayMode_BrowserMode with Eq::{equal, not_equal}

///|
pub extend TrustedWebActivityDisplayMode_BrowserMode with Hash::{
  hash_combine,
  hash,
}

///|
pub extend TrustedWebActivityDisplayMode_BrowserMode with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for TrustedWebActivityDisplayMode_BrowserMode with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "TrustedWebActivityDisplayMode_BrowserMode",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TrustedWebActivityDisplayMode_BrowserMode with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsTrustedWebActivityDisplayMode_BrowserMode {
  fn as_trusted_web_activity_display_mode_browser_mode(Self) -> TrustedWebActivityDisplayMode_BrowserMode
}

///|
pub impl IsTrustedWebActivityDisplayMode_BrowserMode for TrustedWebActivityDisplayMode_BrowserMode with fn as_trusted_web_activity_display_mode_browser_mode(
  self,
) {
  self
}

///|
pub extend TrustedWebActivityDisplayMode_BrowserMode with IsTrustedWebActivityDisplayMode_BrowserMode::{
  as_trusted_web_activity_display_mode_browser_mode,
}

///|
pub impl IsTrustedWebActivityDisplayMode for TrustedWebActivityDisplayMode_BrowserMode with fn as_trusted_web_activity_display_mode(
  self,
) {
  TrustedWebActivityDisplayMode::from_jobject(self.0)
}

///|
pub extend TrustedWebActivityDisplayMode_BrowserMode with IsTrustedWebActivityDisplayMode::{
  as_trusted_web_activity_display_mode,
}

///|
pub impl @JavaLang.IsObject for TrustedWebActivityDisplayMode_BrowserMode with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TrustedWebActivityDisplayMode_BrowserMode with @JavaLang.IsObject::{
  as_object,
}

///|
let m_trusted_web_activity_display_mode_browser_mode__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/trusted/TrustedWebActivityDisplayMode$BrowserMode", b"<init>",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityDisplayMode.BrowserMode#BrowserMode()>
pub fn TrustedWebActivityDisplayMode_BrowserMode::new() -> TrustedWebActivityDisplayMode_BrowserMode {
  let made = m_trusted_web_activity_display_mode_browser_mode__new.invoke_new_0()
  match made {
    Some(obj) => TrustedWebActivityDisplayMode_BrowserMode::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TrustedWebActivityDisplayMode_BrowserMode::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_trusted_web_activity_display_mode_browser_mode__to_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/trusted/TrustedWebActivityDisplayMode$BrowserMode", b"toBundle",
  b"()Landroid/os/Bundle;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityDisplayMode.BrowserMode#toBundle()>
pub fn TrustedWebActivityDisplayMode_BrowserMode::to_bundle(
  self : TrustedWebActivityDisplayMode_BrowserMode,
) -> @AndroidOs.Bundle {
  let value = m_trusted_web_activity_display_mode_browser_mode__to_bundle.invoke_obj_0(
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
pub fn[T : @JniRuntime.JavaObject] TrustedWebActivityDisplayMode_BrowserMode::cast(
  obj : T,
) -> TrustedWebActivityDisplayMode_BrowserMode? {
  @JniRuntime.cast(obj.as_jobject())
}
