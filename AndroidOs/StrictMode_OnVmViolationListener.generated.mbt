///|
/// When #`VmPolicy.Builder#penaltyListener` is enabled, the listener is called on the provided executor when a VM violation occurs.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/StrictMode.OnVmViolationListener>
/// java: android.os.StrictMode$OnVmViolationListener
pub struct StrictMode_OnVmViolationListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for StrictMode_OnVmViolationListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for StrictMode_OnVmViolationListener with fn from_jobject(
  obj,
) {
  StrictMode_OnVmViolationListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for StrictMode_OnVmViolationListener with fn static_class_name() {
  Some(b"android/os/StrictMode$OnVmViolationListener")
}

///|
pub impl Eq for StrictMode_OnVmViolationListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for StrictMode_OnVmViolationListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for StrictMode_OnVmViolationListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend StrictMode_OnVmViolationListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend StrictMode_OnVmViolationListener with Eq::{equal, not_equal}

///|
pub extend StrictMode_OnVmViolationListener with Hash::{hash_combine, hash}

///|
pub extend StrictMode_OnVmViolationListener with Show::{output, to_string}

///|
pub impl @debug.Debug for StrictMode_OnVmViolationListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "StrictMode_OnVmViolationListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend StrictMode_OnVmViolationListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsStrictMode_OnVmViolationListener {
  fn as_strict_mode_on_vm_violation_listener(Self) -> StrictMode_OnVmViolationListener
}

///|
pub impl IsStrictMode_OnVmViolationListener for StrictMode_OnVmViolationListener with fn as_strict_mode_on_vm_violation_listener(
  self,
) {
  self
}

///|
pub extend StrictMode_OnVmViolationListener with IsStrictMode_OnVmViolationListener::{
  as_strict_mode_on_vm_violation_listener,
}

///|
pub impl @JavaLang.IsObject for StrictMode_OnVmViolationListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend StrictMode_OnVmViolationListener with @JavaLang.IsObject::{as_object}

///|
let m_strict_mode_on_vm_violation_listener__on_vm_violation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/StrictMode$OnVmViolationListener", b"onVmViolation", b"(Landroid/os/strictmode/Violation;)V",
  false,
)

///|
/// Called on a VM policy violation.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/StrictMode.OnVmViolationListener#onVmViolation(android.os.strictmode.Violation)>
pub fn[T : @AndroidOsStrictmode.IsViolation] StrictMode_OnVmViolationListener::on_vm_violation(
  self : StrictMode_OnVmViolationListener,
  v : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_strict_mode_on_vm_violation_listener__on_vm_violation.invoke_void_obj(
    self.0,
    v.as_violation().as_jobject(),
  )
}

///|
pub fn StrictMode_OnVmViolationListener::on_vm_violation_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
pub fn[T : @JniRuntime.JavaObject] StrictMode_OnVmViolationListener::cast(
  obj : T,
) -> StrictMode_OnVmViolationListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.os.StrictMode$OnVmViolationListener.onVmViolation`.
pub fn StrictMode_OnVmViolationListener::implement(
  on_vm_violation : (@AndroidOsStrictmode.Violation?) -> Unit raise?,
) -> StrictMode_OnVmViolationListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/os/StrictMode$OnVmViolationListener"],
    (__sig, __args) => {
      if __sig == "onVmViolation(Landroid/os/strictmode/Violation;)V" &&
        __args.length() >= 1 {
        let __a0 : @AndroidOsStrictmode.Violation? = match __args[0] {
          None => None
          Some(obj) => Some(@AndroidOsStrictmode.Violation::from_jobject(obj))
        }
        on_vm_violation(__a0)
        None
      } else {
        None
      }
    },
  )
  StrictMode_OnVmViolationListener::from_jobject(__proxy)
}
