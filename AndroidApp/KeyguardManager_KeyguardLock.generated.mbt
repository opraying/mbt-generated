///|
/// Handle returned by `KeyguardManager#newKeyguardLock` that allows you to temporarily disable / reenable the keyguard (lock screen).
/// Docs: <https://developer.android.com/reference/android/app/KeyguardManager.KeyguardLock>
/// java: android.app.KeyguardManager$KeyguardLock
pub struct KeyguardManager_KeyguardLock(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for KeyguardManager_KeyguardLock with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for KeyguardManager_KeyguardLock with fn from_jobject(
  obj,
) {
  KeyguardManager_KeyguardLock(obj)
}

///|
pub impl @JniRuntime.JavaObject for KeyguardManager_KeyguardLock with fn static_class_name() {
  Some(b"android/app/KeyguardManager$KeyguardLock")
}

///|
pub impl Eq for KeyguardManager_KeyguardLock with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for KeyguardManager_KeyguardLock with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for KeyguardManager_KeyguardLock with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend KeyguardManager_KeyguardLock with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend KeyguardManager_KeyguardLock with Eq::{equal, not_equal}

///|
pub extend KeyguardManager_KeyguardLock with Hash::{hash_combine, hash}

///|
pub extend KeyguardManager_KeyguardLock with Show::{output, to_string}

///|
pub impl @debug.Debug for KeyguardManager_KeyguardLock with fn to_repr(self) {
  @debug.Repr::opaque_(
    "KeyguardManager_KeyguardLock",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend KeyguardManager_KeyguardLock with @debug.Debug::{to_repr}

///|
pub(open) trait IsKeyguardManager_KeyguardLock {
  fn as_keyguard_manager_keyguard_lock(Self) -> KeyguardManager_KeyguardLock
}

///|
pub impl IsKeyguardManager_KeyguardLock for KeyguardManager_KeyguardLock with fn as_keyguard_manager_keyguard_lock(
  self,
) {
  self
}

///|
pub extend KeyguardManager_KeyguardLock with IsKeyguardManager_KeyguardLock::{
  as_keyguard_manager_keyguard_lock,
}

///|
pub impl @JavaLang.IsObject for KeyguardManager_KeyguardLock with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend KeyguardManager_KeyguardLock with @JavaLang.IsObject::{as_object}

///|
let m_keyguard_manager_keyguard_lock__disable_keyguard : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/KeyguardManager$KeyguardLock", b"disableKeyguard", b"()V", false,
)

///|
/// Disable the keyguard from showing.
/// Docs: <https://developer.android.com/reference/android/app/KeyguardManager.KeyguardLock#disableKeyguard()>
pub fn KeyguardManager_KeyguardLock::disable_keyguard(
  self : KeyguardManager_KeyguardLock,
) -> Unit {
  m_keyguard_manager_keyguard_lock__disable_keyguard.invoke_void_0(self.0)
}

///|
let m_keyguard_manager_keyguard_lock__reenable_keyguard : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/KeyguardManager$KeyguardLock", b"reenableKeyguard", b"()V", false,
)

///|
/// Reenable the keyguard.
/// Docs: <https://developer.android.com/reference/android/app/KeyguardManager.KeyguardLock#reenableKeyguard()>
pub fn KeyguardManager_KeyguardLock::reenable_keyguard(
  self : KeyguardManager_KeyguardLock,
) -> Unit {
  m_keyguard_manager_keyguard_lock__reenable_keyguard.invoke_void_0(self.0)
}

///|
pub fn[T : @JniRuntime.JavaObject] KeyguardManager_KeyguardLock::cast(
  obj : T,
) -> KeyguardManager_KeyguardLock? {
  @JniRuntime.cast(obj.as_jobject())
}
