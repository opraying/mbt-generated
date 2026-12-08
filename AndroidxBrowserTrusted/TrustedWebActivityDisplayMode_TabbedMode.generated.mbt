///|
/// Tabbed mode: Experimental display mode where the application can contain multiple web pages inside a single window, commonly used to create a tab bar UI.
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityDisplayMode.TabbedMode>
/// java: androidx.browser.trusted.TrustedWebActivityDisplayMode$TabbedMode
pub struct TrustedWebActivityDisplayMode_TabbedMode(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TrustedWebActivityDisplayMode_TabbedMode with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TrustedWebActivityDisplayMode_TabbedMode with fn from_jobject(
  obj,
) {
  TrustedWebActivityDisplayMode_TabbedMode(obj)
}

///|
pub impl @JniRuntime.JavaObject for TrustedWebActivityDisplayMode_TabbedMode with fn static_class_name() {
  Some(b"androidx/browser/trusted/TrustedWebActivityDisplayMode$TabbedMode")
}

///|
pub impl Eq for TrustedWebActivityDisplayMode_TabbedMode with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for TrustedWebActivityDisplayMode_TabbedMode with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TrustedWebActivityDisplayMode_TabbedMode with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TrustedWebActivityDisplayMode_TabbedMode with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TrustedWebActivityDisplayMode_TabbedMode with Eq::{equal, not_equal}

///|
pub extend TrustedWebActivityDisplayMode_TabbedMode with Hash::{
  hash_combine,
  hash,
}

///|
pub extend TrustedWebActivityDisplayMode_TabbedMode with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for TrustedWebActivityDisplayMode_TabbedMode with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "TrustedWebActivityDisplayMode_TabbedMode",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TrustedWebActivityDisplayMode_TabbedMode with @debug.Debug::{to_repr}

///|
pub(open) trait IsTrustedWebActivityDisplayMode_TabbedMode {
  fn as_trusted_web_activity_display_mode_tabbed_mode(Self) -> TrustedWebActivityDisplayMode_TabbedMode
}

///|
pub impl IsTrustedWebActivityDisplayMode_TabbedMode for TrustedWebActivityDisplayMode_TabbedMode with fn as_trusted_web_activity_display_mode_tabbed_mode(
  self,
) {
  self
}

///|
pub extend TrustedWebActivityDisplayMode_TabbedMode with IsTrustedWebActivityDisplayMode_TabbedMode::{
  as_trusted_web_activity_display_mode_tabbed_mode,
}

///|
pub impl IsTrustedWebActivityDisplayMode for TrustedWebActivityDisplayMode_TabbedMode with fn as_trusted_web_activity_display_mode(
  self,
) {
  TrustedWebActivityDisplayMode::from_jobject(self.0)
}

///|
pub extend TrustedWebActivityDisplayMode_TabbedMode with IsTrustedWebActivityDisplayMode::{
  as_trusted_web_activity_display_mode,
}

///|
pub impl @JavaLang.IsObject for TrustedWebActivityDisplayMode_TabbedMode with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TrustedWebActivityDisplayMode_TabbedMode with @JavaLang.IsObject::{
  as_object,
}

///|
let m_trusted_web_activity_display_mode_tabbed_mode__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/trusted/TrustedWebActivityDisplayMode$TabbedMode", b"<init>",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityDisplayMode.TabbedMode#TabbedMode()>
pub fn TrustedWebActivityDisplayMode_TabbedMode::new() -> TrustedWebActivityDisplayMode_TabbedMode {
  let made = m_trusted_web_activity_display_mode_tabbed_mode__new.invoke_new_0()
  match made {
    Some(obj) => TrustedWebActivityDisplayMode_TabbedMode::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TrustedWebActivityDisplayMode_TabbedMode::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_trusted_web_activity_display_mode_tabbed_mode__to_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/trusted/TrustedWebActivityDisplayMode$TabbedMode", b"toBundle",
  b"()Landroid/os/Bundle;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityDisplayMode.TabbedMode#toBundle()>
pub fn TrustedWebActivityDisplayMode_TabbedMode::to_bundle(
  self : TrustedWebActivityDisplayMode_TabbedMode,
) -> @AndroidOs.Bundle {
  let value = m_trusted_web_activity_display_mode_tabbed_mode__to_bundle.invoke_obj_0(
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
pub fn[T : @JniRuntime.JavaObject] TrustedWebActivityDisplayMode_TabbedMode::cast(
  obj : T,
) -> TrustedWebActivityDisplayMode_TabbedMode? {
  @JniRuntime.cast(obj.as_jobject())
}
