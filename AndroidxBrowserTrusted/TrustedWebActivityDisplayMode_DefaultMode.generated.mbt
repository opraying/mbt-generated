///|
/// Default mode: the system UI (status bar, navigation bar) is shown, and the browser toolbar is hidden while the user is on a verified origin.
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityDisplayMode.DefaultMode>
/// java: androidx.browser.trusted.TrustedWebActivityDisplayMode$DefaultMode
pub struct TrustedWebActivityDisplayMode_DefaultMode(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TrustedWebActivityDisplayMode_DefaultMode with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TrustedWebActivityDisplayMode_DefaultMode with fn from_jobject(
  obj,
) {
  TrustedWebActivityDisplayMode_DefaultMode(obj)
}

///|
pub impl @JniRuntime.JavaObject for TrustedWebActivityDisplayMode_DefaultMode with fn static_class_name() {
  Some(b"androidx/browser/trusted/TrustedWebActivityDisplayMode$DefaultMode")
}

///|
pub impl Eq for TrustedWebActivityDisplayMode_DefaultMode with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for TrustedWebActivityDisplayMode_DefaultMode with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TrustedWebActivityDisplayMode_DefaultMode with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TrustedWebActivityDisplayMode_DefaultMode with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TrustedWebActivityDisplayMode_DefaultMode with Eq::{equal, not_equal}

///|
pub extend TrustedWebActivityDisplayMode_DefaultMode with Hash::{
  hash_combine,
  hash,
}

///|
pub extend TrustedWebActivityDisplayMode_DefaultMode with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for TrustedWebActivityDisplayMode_DefaultMode with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "TrustedWebActivityDisplayMode_DefaultMode",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TrustedWebActivityDisplayMode_DefaultMode with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsTrustedWebActivityDisplayMode_DefaultMode {
  fn as_trusted_web_activity_display_mode_default_mode(Self) -> TrustedWebActivityDisplayMode_DefaultMode
}

///|
pub impl IsTrustedWebActivityDisplayMode_DefaultMode for TrustedWebActivityDisplayMode_DefaultMode with fn as_trusted_web_activity_display_mode_default_mode(
  self,
) {
  self
}

///|
pub extend TrustedWebActivityDisplayMode_DefaultMode with IsTrustedWebActivityDisplayMode_DefaultMode::{
  as_trusted_web_activity_display_mode_default_mode,
}

///|
pub impl IsTrustedWebActivityDisplayMode for TrustedWebActivityDisplayMode_DefaultMode with fn as_trusted_web_activity_display_mode(
  self,
) {
  TrustedWebActivityDisplayMode::from_jobject(self.0)
}

///|
pub extend TrustedWebActivityDisplayMode_DefaultMode with IsTrustedWebActivityDisplayMode::{
  as_trusted_web_activity_display_mode,
}

///|
pub impl @JavaLang.IsObject for TrustedWebActivityDisplayMode_DefaultMode with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TrustedWebActivityDisplayMode_DefaultMode with @JavaLang.IsObject::{
  as_object,
}

///|
let m_trusted_web_activity_display_mode_default_mode__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/trusted/TrustedWebActivityDisplayMode$DefaultMode", b"<init>",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityDisplayMode.DefaultMode#DefaultMode()>
pub fn TrustedWebActivityDisplayMode_DefaultMode::new() -> TrustedWebActivityDisplayMode_DefaultMode {
  let made = m_trusted_web_activity_display_mode_default_mode__new.invoke_new_0()
  match made {
    Some(obj) => TrustedWebActivityDisplayMode_DefaultMode::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TrustedWebActivityDisplayMode_DefaultMode::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_trusted_web_activity_display_mode_default_mode__to_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/trusted/TrustedWebActivityDisplayMode$DefaultMode", b"toBundle",
  b"()Landroid/os/Bundle;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityDisplayMode.DefaultMode#toBundle()>
pub fn TrustedWebActivityDisplayMode_DefaultMode::to_bundle(
  self : TrustedWebActivityDisplayMode_DefaultMode,
) -> @AndroidOs.Bundle {
  let value = m_trusted_web_activity_display_mode_default_mode__to_bundle.invoke_obj_0(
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
pub fn[T : @JniRuntime.JavaObject] TrustedWebActivityDisplayMode_DefaultMode::cast(
  obj : T,
) -> TrustedWebActivityDisplayMode_DefaultMode? {
  @JniRuntime.cast(obj.as_jobject())
}
