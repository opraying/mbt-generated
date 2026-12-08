///|
/// Represents display mode of a Trusted Web Activity.
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityDisplayMode>
/// java: androidx.browser.trusted.TrustedWebActivityDisplayMode
pub struct TrustedWebActivityDisplayMode(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TrustedWebActivityDisplayMode with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TrustedWebActivityDisplayMode with fn from_jobject(
  obj,
) {
  TrustedWebActivityDisplayMode(obj)
}

///|
pub impl @JniRuntime.JavaObject for TrustedWebActivityDisplayMode with fn static_class_name() {
  Some(b"androidx/browser/trusted/TrustedWebActivityDisplayMode")
}

///|
pub impl Eq for TrustedWebActivityDisplayMode with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TrustedWebActivityDisplayMode with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TrustedWebActivityDisplayMode with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TrustedWebActivityDisplayMode with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TrustedWebActivityDisplayMode with Eq::{equal, not_equal}

///|
pub extend TrustedWebActivityDisplayMode with Hash::{hash_combine, hash}

///|
pub extend TrustedWebActivityDisplayMode with Show::{output, to_string}

///|
pub impl @debug.Debug for TrustedWebActivityDisplayMode with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TrustedWebActivityDisplayMode",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TrustedWebActivityDisplayMode with @debug.Debug::{to_repr}

///|
pub(open) trait IsTrustedWebActivityDisplayMode {
  fn as_trusted_web_activity_display_mode(Self) -> TrustedWebActivityDisplayMode
}

///|
pub impl IsTrustedWebActivityDisplayMode for TrustedWebActivityDisplayMode with fn as_trusted_web_activity_display_mode(
  self,
) {
  self
}

///|
pub extend TrustedWebActivityDisplayMode with IsTrustedWebActivityDisplayMode::{
  as_trusted_web_activity_display_mode,
}

///|
pub impl @JavaLang.IsObject for TrustedWebActivityDisplayMode with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TrustedWebActivityDisplayMode with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityDisplayMode#KEY_ID>
pub const TrustedWebActivityDisplayMode_KEY_ID : String = "androidx.browser.trusted.displaymode.KEY_ID"

///|
let m_trusted_web_activity_display_mode__from_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/trusted/TrustedWebActivityDisplayMode", b"fromBundle", b"(Landroid/os/Bundle;)Landroidx/browser/trusted/TrustedWebActivityDisplayMode;",
  true,
)

///|
/// Unpacks the object from a `Bundle`.
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityDisplayMode#fromBundle(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] TrustedWebActivityDisplayMode::from_bundle(
  bundle : T,
) -> TrustedWebActivityDisplayMode {
  let value = m_trusted_web_activity_display_mode__from_bundle.invoke_static_obj_obj(
    bundle.as_bundle().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TrustedWebActivityDisplayMode::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TrustedWebActivityDisplayMode::from_jobject(obj)
  }
}

///|
let m_trusted_web_activity_display_mode__to_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/trusted/TrustedWebActivityDisplayMode", b"toBundle", b"()Landroid/os/Bundle;",
  false,
)

///|
/// Packs the object into a `Bundle`.
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityDisplayMode#toBundle()>
pub fn TrustedWebActivityDisplayMode::to_bundle(
  self : TrustedWebActivityDisplayMode,
) -> @AndroidOs.Bundle {
  let value = m_trusted_web_activity_display_mode__to_bundle.invoke_obj_0(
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
pub fn[T : @JniRuntime.JavaObject] TrustedWebActivityDisplayMode::cast(
  obj : T,
) -> TrustedWebActivityDisplayMode? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.browser.trusted.TrustedWebActivityDisplayMode.toBundle`.
pub fn TrustedWebActivityDisplayMode::implement(
  to_bundle : () -> @AndroidOs.Bundle raise?,
) -> TrustedWebActivityDisplayMode raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/browser/trusted/TrustedWebActivityDisplayMode"],
    (__sig, _args) => {
      if __sig == "toBundle()Landroid/os/Bundle;" {
        Some(to_bundle().as_jobject())
      } else {
        None
      }
    },
  )
  TrustedWebActivityDisplayMode::from_jobject(__proxy)
}
