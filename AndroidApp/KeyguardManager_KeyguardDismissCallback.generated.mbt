///|
/// Callback passed to `KeyguardManager#requestDismissKeyguard(Activity, KeyguardDismissCallback)` to notify caller of result.
/// Docs: <https://developer.android.com/reference/android/app/KeyguardManager.KeyguardDismissCallback>
/// java: android.app.KeyguardManager$KeyguardDismissCallback
pub struct KeyguardManager_KeyguardDismissCallback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for KeyguardManager_KeyguardDismissCallback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for KeyguardManager_KeyguardDismissCallback with fn from_jobject(
  obj,
) {
  KeyguardManager_KeyguardDismissCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for KeyguardManager_KeyguardDismissCallback with fn static_class_name() {
  Some(b"android/app/KeyguardManager$KeyguardDismissCallback")
}

///|
pub impl Eq for KeyguardManager_KeyguardDismissCallback with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for KeyguardManager_KeyguardDismissCallback with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for KeyguardManager_KeyguardDismissCallback with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend KeyguardManager_KeyguardDismissCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend KeyguardManager_KeyguardDismissCallback with Eq::{equal, not_equal}

///|
pub extend KeyguardManager_KeyguardDismissCallback with Hash::{
  hash_combine,
  hash,
}

///|
pub extend KeyguardManager_KeyguardDismissCallback with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for KeyguardManager_KeyguardDismissCallback with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "KeyguardManager_KeyguardDismissCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend KeyguardManager_KeyguardDismissCallback with @debug.Debug::{to_repr}

///|
pub(open) trait IsKeyguardManager_KeyguardDismissCallback {
  fn as_keyguard_manager_keyguard_dismiss_callback(Self) -> KeyguardManager_KeyguardDismissCallback
}

///|
pub impl IsKeyguardManager_KeyguardDismissCallback for KeyguardManager_KeyguardDismissCallback with fn as_keyguard_manager_keyguard_dismiss_callback(
  self,
) {
  self
}

///|
pub extend KeyguardManager_KeyguardDismissCallback with IsKeyguardManager_KeyguardDismissCallback::{
  as_keyguard_manager_keyguard_dismiss_callback,
}

///|
pub impl @JavaLang.IsObject for KeyguardManager_KeyguardDismissCallback with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend KeyguardManager_KeyguardDismissCallback with @JavaLang.IsObject::{
  as_object,
}

///|
let m_keyguard_manager_keyguard_dismiss_callback__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/KeyguardManager$KeyguardDismissCallback", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/KeyguardManager.KeyguardDismissCallback#KeyguardDismissCallback()>
pub fn KeyguardManager_KeyguardDismissCallback::new() -> KeyguardManager_KeyguardDismissCallback {
  let made = m_keyguard_manager_keyguard_dismiss_callback__new.invoke_new_0()
  match made {
    Some(obj) => KeyguardManager_KeyguardDismissCallback::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      KeyguardManager_KeyguardDismissCallback::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_keyguard_manager_keyguard_dismiss_callback__on_dismiss_cancelled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/KeyguardManager$KeyguardDismissCallback", b"onDismissCancelled",
  b"()V", false,
)

///|
/// Called when dismissing Keyguard has been cancelled, i.e.
/// Docs: <https://developer.android.com/reference/android/app/KeyguardManager.KeyguardDismissCallback#onDismissCancelled()>
pub fn KeyguardManager_KeyguardDismissCallback::on_dismiss_cancelled(
  self : KeyguardManager_KeyguardDismissCallback,
) -> Unit {
  m_keyguard_manager_keyguard_dismiss_callback__on_dismiss_cancelled.invoke_void_0(
    self.0,
  )
}

///|
let m_keyguard_manager_keyguard_dismiss_callback__on_dismiss_error : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/KeyguardManager$KeyguardDismissCallback", b"onDismissError", b"()V",
  false,
)

///|
/// Called when dismissing Keyguard is currently not feasible, i.e.
/// Docs: <https://developer.android.com/reference/android/app/KeyguardManager.KeyguardDismissCallback#onDismissError()>
pub fn KeyguardManager_KeyguardDismissCallback::on_dismiss_error(
  self : KeyguardManager_KeyguardDismissCallback,
) -> Unit {
  m_keyguard_manager_keyguard_dismiss_callback__on_dismiss_error.invoke_void_0(
    self.0,
  )
}

///|
let m_keyguard_manager_keyguard_dismiss_callback__on_dismiss_succeeded : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/KeyguardManager$KeyguardDismissCallback", b"onDismissSucceeded",
  b"()V", false,
)

///|
/// Called when dismissing Keyguard has succeeded and the device is now unlocked.
/// Docs: <https://developer.android.com/reference/android/app/KeyguardManager.KeyguardDismissCallback#onDismissSucceeded()>
pub fn KeyguardManager_KeyguardDismissCallback::on_dismiss_succeeded(
  self : KeyguardManager_KeyguardDismissCallback,
) -> Unit {
  m_keyguard_manager_keyguard_dismiss_callback__on_dismiss_succeeded.invoke_void_0(
    self.0,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] KeyguardManager_KeyguardDismissCallback::cast(
  obj : T,
) -> KeyguardManager_KeyguardDismissCallback? {
  @JniRuntime.cast(obj.as_jobject())
}
