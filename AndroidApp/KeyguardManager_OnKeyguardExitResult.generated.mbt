///|
/// Callback passed to `KeyguardManager#exitKeyguardSecurely` to notify caller of result.
/// Docs: <https://developer.android.com/reference/android/app/KeyguardManager.OnKeyguardExitResult>
/// java: android.app.KeyguardManager$OnKeyguardExitResult
pub struct KeyguardManager_OnKeyguardExitResult(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for KeyguardManager_OnKeyguardExitResult with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for KeyguardManager_OnKeyguardExitResult with fn from_jobject(
  obj,
) {
  KeyguardManager_OnKeyguardExitResult(obj)
}

///|
pub impl @JniRuntime.JavaObject for KeyguardManager_OnKeyguardExitResult with fn static_class_name() {
  Some(b"android/app/KeyguardManager$OnKeyguardExitResult")
}

///|
pub impl Eq for KeyguardManager_OnKeyguardExitResult with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for KeyguardManager_OnKeyguardExitResult with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for KeyguardManager_OnKeyguardExitResult with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend KeyguardManager_OnKeyguardExitResult with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend KeyguardManager_OnKeyguardExitResult with Eq::{equal, not_equal}

///|
pub extend KeyguardManager_OnKeyguardExitResult with Hash::{hash_combine, hash}

///|
pub extend KeyguardManager_OnKeyguardExitResult with Show::{output, to_string}

///|
pub impl @debug.Debug for KeyguardManager_OnKeyguardExitResult with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "KeyguardManager_OnKeyguardExitResult",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend KeyguardManager_OnKeyguardExitResult with @debug.Debug::{to_repr}

///|
pub(open) trait IsKeyguardManager_OnKeyguardExitResult {
  fn as_keyguard_manager_on_keyguard_exit_result(Self) -> KeyguardManager_OnKeyguardExitResult
}

///|
pub impl IsKeyguardManager_OnKeyguardExitResult for KeyguardManager_OnKeyguardExitResult with fn as_keyguard_manager_on_keyguard_exit_result(
  self,
) {
  self
}

///|
pub extend KeyguardManager_OnKeyguardExitResult with IsKeyguardManager_OnKeyguardExitResult::{
  as_keyguard_manager_on_keyguard_exit_result,
}

///|
pub impl @JavaLang.IsObject for KeyguardManager_OnKeyguardExitResult with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend KeyguardManager_OnKeyguardExitResult with @JavaLang.IsObject::{
  as_object,
}

///|
let m_keyguard_manager_on_keyguard_exit_result__on_keyguard_exit_result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/KeyguardManager$OnKeyguardExitResult", b"onKeyguardExitResult", b"(Z)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/KeyguardManager.OnKeyguardExitResult#onKeyguardExitResult(boolean)>
pub fn KeyguardManager_OnKeyguardExitResult::on_keyguard_exit_result(
  self : KeyguardManager_OnKeyguardExitResult,
  success : Bool,
) -> Unit {
  m_keyguard_manager_on_keyguard_exit_result__on_keyguard_exit_result.invoke_void_bool(
    self.0,
    success,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] KeyguardManager_OnKeyguardExitResult::cast(
  obj : T,
) -> KeyguardManager_OnKeyguardExitResult? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.app.KeyguardManager$OnKeyguardExitResult.onKeyguardExitResult`.
pub fn KeyguardManager_OnKeyguardExitResult::implement(
  on_keyguard_exit_result : (Bool) -> Unit raise?,
) -> KeyguardManager_OnKeyguardExitResult raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/app/KeyguardManager$OnKeyguardExitResult"],
    (__sig, __args) => {
      if __sig == "onKeyguardExitResult(Z)V" && __args.length() >= 1 {
        let __a0 = @JniRuntime.unbox_bool(__args[0])
        on_keyguard_exit_result(__a0)
        None
      } else {
        None
      }
    },
  )
  KeyguardManager_OnKeyguardExitResult::from_jobject(__proxy)
}
