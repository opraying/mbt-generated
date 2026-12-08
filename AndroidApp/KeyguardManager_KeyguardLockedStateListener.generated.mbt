///|
/// Listener for keyguard locked state changes.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/KeyguardManager.KeyguardLockedStateListener>
/// java: android.app.KeyguardManager$KeyguardLockedStateListener
pub struct KeyguardManager_KeyguardLockedStateListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for KeyguardManager_KeyguardLockedStateListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for KeyguardManager_KeyguardLockedStateListener with fn from_jobject(
  obj,
) {
  KeyguardManager_KeyguardLockedStateListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for KeyguardManager_KeyguardLockedStateListener with fn static_class_name() {
  Some(b"android/app/KeyguardManager$KeyguardLockedStateListener")
}

///|
pub impl Eq for KeyguardManager_KeyguardLockedStateListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for KeyguardManager_KeyguardLockedStateListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for KeyguardManager_KeyguardLockedStateListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend KeyguardManager_KeyguardLockedStateListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend KeyguardManager_KeyguardLockedStateListener with Eq::{
  equal,
  not_equal,
}

///|
pub extend KeyguardManager_KeyguardLockedStateListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend KeyguardManager_KeyguardLockedStateListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for KeyguardManager_KeyguardLockedStateListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "KeyguardManager_KeyguardLockedStateListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend KeyguardManager_KeyguardLockedStateListener with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsKeyguardManager_KeyguardLockedStateListener {
  fn as_keyguard_manager_keyguard_locked_state_listener(Self) -> KeyguardManager_KeyguardLockedStateListener
}

///|
pub impl IsKeyguardManager_KeyguardLockedStateListener for KeyguardManager_KeyguardLockedStateListener with fn as_keyguard_manager_keyguard_locked_state_listener(
  self,
) {
  self
}

///|
pub extend KeyguardManager_KeyguardLockedStateListener with IsKeyguardManager_KeyguardLockedStateListener::{
  as_keyguard_manager_keyguard_locked_state_listener,
}

///|
pub impl @JavaLang.IsObject for KeyguardManager_KeyguardLockedStateListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend KeyguardManager_KeyguardLockedStateListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_keyguard_manager_keyguard_locked_state_listener__on_keyguard_locked_state_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/KeyguardManager$KeyguardLockedStateListener", b"onKeyguardLockedStateChanged",
  b"(Z)V", false,
)

///|
/// Callback function that executes when the keyguard locked state changes.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/KeyguardManager.KeyguardLockedStateListener#onKeyguardLockedStateChanged(boolean)>
pub fn KeyguardManager_KeyguardLockedStateListener::on_keyguard_locked_state_changed(
  self : KeyguardManager_KeyguardLockedStateListener,
  is_keyguard_locked : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_keyguard_manager_keyguard_locked_state_listener__on_keyguard_locked_state_changed.invoke_void_bool(
    self.0,
    is_keyguard_locked,
  )
}

///|
pub fn KeyguardManager_KeyguardLockedStateListener::on_keyguard_locked_state_changed_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] KeyguardManager_KeyguardLockedStateListener::cast(
  obj : T,
) -> KeyguardManager_KeyguardLockedStateListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.app.KeyguardManager$KeyguardLockedStateListener.onKeyguardLockedStateChanged`.
pub fn KeyguardManager_KeyguardLockedStateListener::implement(
  on_keyguard_locked_state_changed : (Bool) -> Unit raise?,
) -> KeyguardManager_KeyguardLockedStateListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/app/KeyguardManager$KeyguardLockedStateListener"],
    (__sig, __args) => {
      if __sig == "onKeyguardLockedStateChanged(Z)V" && __args.length() >= 1 {
        let __a0 = @JniRuntime.unbox_bool(__args[0])
        on_keyguard_locked_state_changed(__a0)
        None
      } else {
        None
      }
    },
  )
  KeyguardManager_KeyguardLockedStateListener::from_jobject(__proxy)
}
