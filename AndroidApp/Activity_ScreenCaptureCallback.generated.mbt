///|
/// Interface for observing screen captures of an `Activity`.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity.ScreenCaptureCallback>
/// java: android.app.Activity$ScreenCaptureCallback
pub struct Activity_ScreenCaptureCallback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Activity_ScreenCaptureCallback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Activity_ScreenCaptureCallback with fn from_jobject(
  obj,
) {
  Activity_ScreenCaptureCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for Activity_ScreenCaptureCallback with fn static_class_name() {
  Some(b"android/app/Activity$ScreenCaptureCallback")
}

///|
pub impl Eq for Activity_ScreenCaptureCallback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Activity_ScreenCaptureCallback with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Activity_ScreenCaptureCallback with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Activity_ScreenCaptureCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Activity_ScreenCaptureCallback with Eq::{equal, not_equal}

///|
pub extend Activity_ScreenCaptureCallback with Hash::{hash_combine, hash}

///|
pub extend Activity_ScreenCaptureCallback with Show::{output, to_string}

///|
pub impl @debug.Debug for Activity_ScreenCaptureCallback with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Activity_ScreenCaptureCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Activity_ScreenCaptureCallback with @debug.Debug::{to_repr}

///|
pub(open) trait IsActivity_ScreenCaptureCallback {
  fn as_activity_screen_capture_callback(Self) -> Activity_ScreenCaptureCallback
}

///|
pub impl IsActivity_ScreenCaptureCallback for Activity_ScreenCaptureCallback with fn as_activity_screen_capture_callback(
  self,
) {
  self
}

///|
pub extend Activity_ScreenCaptureCallback with IsActivity_ScreenCaptureCallback::{
  as_activity_screen_capture_callback,
}

///|
pub impl @JavaLang.IsObject for Activity_ScreenCaptureCallback with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Activity_ScreenCaptureCallback with @JavaLang.IsObject::{as_object}

///|
let m_activity_screen_capture_callback__on_screen_captured : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity$ScreenCaptureCallback", b"onScreenCaptured", b"()V", false,
)

///|
/// Called when one of the monitored activities is captured.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity.ScreenCaptureCallback#onScreenCaptured()>
pub fn Activity_ScreenCaptureCallback::on_screen_captured(
  self : Activity_ScreenCaptureCallback,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_activity_screen_capture_callback__on_screen_captured.invoke_void_0(self.0)
}

///|
pub fn Activity_ScreenCaptureCallback::on_screen_captured_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] Activity_ScreenCaptureCallback::cast(
  obj : T,
) -> Activity_ScreenCaptureCallback? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.app.Activity$ScreenCaptureCallback.onScreenCaptured`.
pub fn Activity_ScreenCaptureCallback::implement(
  on_screen_captured : () -> Unit raise?,
) -> Activity_ScreenCaptureCallback raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/app/Activity$ScreenCaptureCallback"],
    (__sig, _args) => {
      if __sig == "onScreenCaptured()V" {
        on_screen_captured()
        None
      } else {
        None
      }
    },
  )
  Activity_ScreenCaptureCallback::from_jobject(__proxy)
}
