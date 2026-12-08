///|
/// When #`ThreadPolicy.Builder#penaltyListener` is enabled, the listener is called on the provided executor when a Thread violation occurs.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/StrictMode.OnThreadViolationListener>
/// java: android.os.StrictMode$OnThreadViolationListener
pub struct StrictMode_OnThreadViolationListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for StrictMode_OnThreadViolationListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for StrictMode_OnThreadViolationListener with fn from_jobject(
  obj,
) {
  StrictMode_OnThreadViolationListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for StrictMode_OnThreadViolationListener with fn static_class_name() {
  Some(b"android/os/StrictMode$OnThreadViolationListener")
}

///|
pub impl Eq for StrictMode_OnThreadViolationListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for StrictMode_OnThreadViolationListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for StrictMode_OnThreadViolationListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend StrictMode_OnThreadViolationListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend StrictMode_OnThreadViolationListener with Eq::{equal, not_equal}

///|
pub extend StrictMode_OnThreadViolationListener with Hash::{hash_combine, hash}

///|
pub extend StrictMode_OnThreadViolationListener with Show::{output, to_string}

///|
pub impl @debug.Debug for StrictMode_OnThreadViolationListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "StrictMode_OnThreadViolationListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend StrictMode_OnThreadViolationListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsStrictMode_OnThreadViolationListener {
  fn as_strict_mode_on_thread_violation_listener(Self) -> StrictMode_OnThreadViolationListener
}

///|
pub impl IsStrictMode_OnThreadViolationListener for StrictMode_OnThreadViolationListener with fn as_strict_mode_on_thread_violation_listener(
  self,
) {
  self
}

///|
pub extend StrictMode_OnThreadViolationListener with IsStrictMode_OnThreadViolationListener::{
  as_strict_mode_on_thread_violation_listener,
}

///|
pub impl @JavaLang.IsObject for StrictMode_OnThreadViolationListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend StrictMode_OnThreadViolationListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_strict_mode_on_thread_violation_listener__on_thread_violation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/StrictMode$OnThreadViolationListener", b"onThreadViolation", b"(Landroid/os/strictmode/Violation;)V",
  false,
)

///|
/// Called on a thread policy violation.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/StrictMode.OnThreadViolationListener#onThreadViolation(android.os.strictmode.Violation)>
pub fn[T : @AndroidOsStrictmode.IsViolation] StrictMode_OnThreadViolationListener::on_thread_violation(
  self : StrictMode_OnThreadViolationListener,
  v : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_strict_mode_on_thread_violation_listener__on_thread_violation.invoke_void_obj(
    self.0,
    v.as_violation().as_jobject(),
  )
}

///|
pub fn StrictMode_OnThreadViolationListener::on_thread_violation_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
pub fn[T : @JniRuntime.JavaObject] StrictMode_OnThreadViolationListener::cast(
  obj : T,
) -> StrictMode_OnThreadViolationListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.os.StrictMode$OnThreadViolationListener.onThreadViolation`.
pub fn StrictMode_OnThreadViolationListener::implement(
  on_thread_violation : (@AndroidOsStrictmode.Violation?) -> Unit raise?,
) -> StrictMode_OnThreadViolationListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/os/StrictMode$OnThreadViolationListener"],
    (__sig, __args) => {
      if __sig == "onThreadViolation(Landroid/os/strictmode/Violation;)V" &&
        __args.length() >= 1 {
        let __a0 : @AndroidOsStrictmode.Violation? = match __args[0] {
          None => None
          Some(obj) => Some(@AndroidOsStrictmode.Violation::from_jobject(obj))
        }
        on_thread_violation(__a0)
        None
      } else {
        None
      }
    },
  )
  StrictMode_OnThreadViolationListener::from_jobject(__proxy)
}
