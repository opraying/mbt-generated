///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/window/OnBackInvokedCallback>
/// java: android.window.OnBackInvokedCallback
pub struct OnBackInvokedCallback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for OnBackInvokedCallback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for OnBackInvokedCallback with fn from_jobject(
  obj,
) {
  OnBackInvokedCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for OnBackInvokedCallback with fn static_class_name() {
  Some(b"android/window/OnBackInvokedCallback")
}

///|
pub impl Eq for OnBackInvokedCallback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for OnBackInvokedCallback with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for OnBackInvokedCallback with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend OnBackInvokedCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend OnBackInvokedCallback with Eq::{equal, not_equal}

///|
pub extend OnBackInvokedCallback with Hash::{hash_combine, hash}

///|
pub extend OnBackInvokedCallback with Show::{output, to_string}

///|
pub impl @debug.Debug for OnBackInvokedCallback with fn to_repr(self) {
  @debug.Repr::opaque_(
    "OnBackInvokedCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend OnBackInvokedCallback with @debug.Debug::{to_repr}

///|
pub(open) trait IsOnBackInvokedCallback {
  fn as_on_back_invoked_callback(Self) -> OnBackInvokedCallback
}

///|
pub impl IsOnBackInvokedCallback for OnBackInvokedCallback with fn as_on_back_invoked_callback(
  self,
) {
  self
}

///|
pub extend OnBackInvokedCallback with IsOnBackInvokedCallback::{
  as_on_back_invoked_callback,
}

///|
pub impl @JavaLang.IsObject for OnBackInvokedCallback with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend OnBackInvokedCallback with @JavaLang.IsObject::{as_object}

///|
let m_on_back_invoked_callback__on_back_invoked : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/window/OnBackInvokedCallback", b"onBackInvoked", b"()V", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/window/OnBackInvokedCallback#onBackInvoked()>
pub fn OnBackInvokedCallback::on_back_invoked(
  self : OnBackInvokedCallback,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_on_back_invoked_callback__on_back_invoked.invoke_void_0(self.0)
}

///|
pub fn OnBackInvokedCallback::on_back_invoked_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] OnBackInvokedCallback::cast(
  obj : T,
) -> OnBackInvokedCallback? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.window.OnBackInvokedCallback.onBackInvoked`.
pub fn OnBackInvokedCallback::implement(
  on_back_invoked : () -> Unit raise?,
) -> OnBackInvokedCallback raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/window/OnBackInvokedCallback"],
    (__sig, _args) => {
      if __sig == "onBackInvoked()V" {
        on_back_invoked()
        None
      } else {
        None
      }
    },
  )
  OnBackInvokedCallback::from_jobject(__proxy)
}
