/// Class to manage and query the state of the lock screen (also known as Keyguard).
/// Docs: <https://developer.android.com/reference/android/app/KeyguardManager>
/// java: android.app.KeyguardManager
pub struct KeyguardManager(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for KeyguardManager with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for KeyguardManager with from_jobject(obj) {
  KeyguardManager(obj)
}

pub impl @JniRuntime.JavaObject for KeyguardManager with static_class_name() {
  Some(b"android/app/KeyguardManager")
}

pub impl Eq for KeyguardManager with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for KeyguardManager with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for KeyguardManager with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend KeyguardManager with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend KeyguardManager with Eq::{equal, not_equal}

pub extend KeyguardManager with Hash::{hash_combine, hash}

pub extend KeyguardManager with Show::{output, to_string}

pub impl @debug.Debug for KeyguardManager with to_repr(self) {
  @debug.Repr::opaque_("KeyguardManager", @debug.Repr::literal(self.0.to_string()))
}

pub extend KeyguardManager with @debug.Debug::{to_repr}

pub(open) trait IsKeyguardManager {
  as_keyguard_manager(Self) -> KeyguardManager
}

pub impl IsKeyguardManager for KeyguardManager with as_keyguard_manager(self) {
  self
}

pub extend KeyguardManager with IsKeyguardManager::{as_keyguard_manager}

pub impl @JavaLang.IsObject for KeyguardManager with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend KeyguardManager with @JavaLang.IsObject::{as_object}

let m_keyguard_manager__add_keyguard_locked_state_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/app/KeyguardManager", b"addKeyguardLockedStateListener", b"(Ljava/util/concurrent/Executor;Landroid/app/KeyguardManager$KeyguardLockedStateListener;)V", false)
/// Registers a listener to execute when the keyguard locked state changes.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/KeyguardManager#addKeyguardLockedStateListener(java.util.concurrent.Executor,%20android.app.KeyguardManager.KeyguardLockedStateListener)>
pub fn[T0 : @JavaUtilConcurrent.IsExecutor, T1 : IsKeyguardManager_KeyguardLockedStateListener] KeyguardManager::add_keyguard_locked_state_listener(self : KeyguardManager, executor : T0, listener : T1) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_keyguard_manager__add_keyguard_locked_state_listener.borrow_args(2)
  let held0 = executor.as_executor().as_jobject()
  args.set_obj(0, held0)
  let held1 = listener.as_keyguard_manager_keyguard_locked_state_listener().as_jobject()
  args.set_obj(1, held1)
  m_keyguard_manager__add_keyguard_locked_state_listener.invoke_void(self.0, args)
  m_keyguard_manager__add_keyguard_locked_state_listener.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}
pub fn KeyguardManager::add_keyguard_locked_state_listener_available() -> Bool {
  @JniRuntime.api_available(33)
}

let m_keyguard_manager__create_confirm_device_credential_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/app/KeyguardManager", b"createConfirmDeviceCredentialIntent", b"(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/Intent;", false)
/// Get an intent to prompt the user to confirm credentials (pin, pattern, password or biometrics if enrolled) for the current user of the device.
/// Docs: <https://developer.android.com/reference/android/app/KeyguardManager#createConfirmDeviceCredentialIntent(java.lang.CharSequence,%20java.lang.CharSequence)>
pub fn[T0 : @JavaLang.ToCharSequence, T1 : @JavaLang.ToCharSequence] KeyguardManager::create_confirm_device_credential_intent(self : KeyguardManager, title : T0, description : T1) -> @AndroidContent.Intent? {
  let args = m_keyguard_manager__create_confirm_device_credential_intent.borrow_args(2)
  let held0 = title.to_char_sequence()
  args.set_obj(0, held0)
  let held1 = description.to_char_sequence()
  args.set_obj(1, held1)
  let value = m_keyguard_manager__create_confirm_device_credential_intent.invoke_obj(self.0, args)
  m_keyguard_manager__create_confirm_device_credential_intent.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.Intent::from_jobject(obj))
  }
}

let m_keyguard_manager__exit_keyguard_securely : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/app/KeyguardManager", b"exitKeyguardSecurely", b"(Landroid/app/KeyguardManager$OnKeyguardExitResult;)V", false)
/// Exit the keyguard securely.
/// Docs: <https://developer.android.com/reference/android/app/KeyguardManager#exitKeyguardSecurely(android.app.KeyguardManager.OnKeyguardExitResult)>
pub fn[T : IsKeyguardManager_OnKeyguardExitResult] KeyguardManager::exit_keyguard_securely(self : KeyguardManager, callback : T) -> Unit {
  m_keyguard_manager__exit_keyguard_securely.invoke_void_obj(self.0, callback.as_keyguard_manager_on_keyguard_exit_result().as_jobject())
}

let m_keyguard_manager__in_keyguard_restricted_input_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/app/KeyguardManager", b"inKeyguardRestrictedInputMode", b"()Z", false)
/// Returns whether the lock screen is showing.
/// Docs: <https://developer.android.com/reference/android/app/KeyguardManager#inKeyguardRestrictedInputMode()>
pub fn KeyguardManager::in_keyguard_restricted_input_mode(self : KeyguardManager) -> Bool {
  let value = m_keyguard_manager__in_keyguard_restricted_input_mode.invoke_bool_0(self.0)
  value
}

let m_keyguard_manager__is_device_locked : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/app/KeyguardManager", b"isDeviceLocked", b"()Z", false)
/// Returns whether the device is currently locked for the user.
/// Docs: <https://developer.android.com/reference/android/app/KeyguardManager#isDeviceLocked()>
pub fn KeyguardManager::is_device_locked(self : KeyguardManager) -> Bool {
  let value = m_keyguard_manager__is_device_locked.invoke_bool_0(self.0)
  value
}

let m_keyguard_manager__is_device_secure : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/app/KeyguardManager", b"isDeviceSecure", b"()Z", false)
/// Returns whether the user has a secure lock screen.
/// Docs: <https://developer.android.com/reference/android/app/KeyguardManager#isDeviceSecure()>
pub fn KeyguardManager::is_device_secure(self : KeyguardManager) -> Bool {
  let value = m_keyguard_manager__is_device_secure.invoke_bool_0(self.0)
  value
}

let m_keyguard_manager__is_keyguard_locked : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/app/KeyguardManager", b"isKeyguardLocked", b"()Z", false)
/// Returns whether the lock screen (also known as Keyguard) is showing.
/// Docs: <https://developer.android.com/reference/android/app/KeyguardManager#isKeyguardLocked()>
pub fn KeyguardManager::is_keyguard_locked(self : KeyguardManager) -> Bool {
  let value = m_keyguard_manager__is_keyguard_locked.invoke_bool_0(self.0)
  value
}

let m_keyguard_manager__is_keyguard_secure : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/app/KeyguardManager", b"isKeyguardSecure", b"()Z", false)
/// Returns whether the user has a secure lock screen or there is a locked SIM card.
/// Docs: <https://developer.android.com/reference/android/app/KeyguardManager#isKeyguardSecure()>
pub fn KeyguardManager::is_keyguard_secure(self : KeyguardManager) -> Bool {
  let value = m_keyguard_manager__is_keyguard_secure.invoke_bool_0(self.0)
  value
}

let m_keyguard_manager__new_keyguard_lock : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/app/KeyguardManager", b"newKeyguardLock", b"(Ljava/lang/String;)Landroid/app/KeyguardManager$KeyguardLock;", false)
/// Enables you to temporarily disable / reenable the keyguard (lock screen).
/// Docs: <https://developer.android.com/reference/android/app/KeyguardManager#newKeyguardLock(java.lang.String)>
pub fn KeyguardManager::new_keyguard_lock(self : KeyguardManager, tag : String) -> KeyguardManager_KeyguardLock? {
  let args = m_keyguard_manager__new_keyguard_lock.borrow_args(1)
  args.set_string(0, tag)
  let value = m_keyguard_manager__new_keyguard_lock.invoke_obj(self.0, args)
  args.drop_locals()
  m_keyguard_manager__new_keyguard_lock.release_args()
  match value {
    None => None
    Some(obj) => Some(KeyguardManager_KeyguardLock::from_jobject(obj))
  }
}

let m_keyguard_manager__remove_keyguard_locked_state_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/app/KeyguardManager", b"removeKeyguardLockedStateListener", b"(Landroid/app/KeyguardManager$KeyguardLockedStateListener;)V", false)
/// Unregisters a listener that executes when the keyguard locked state changes.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/KeyguardManager#removeKeyguardLockedStateListener(android.app.KeyguardManager.KeyguardLockedStateListener)>
pub fn[T : IsKeyguardManager_KeyguardLockedStateListener] KeyguardManager::remove_keyguard_locked_state_listener(self : KeyguardManager, listener : T) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_keyguard_manager__remove_keyguard_locked_state_listener.invoke_void_obj(self.0, listener.as_keyguard_manager_keyguard_locked_state_listener().as_jobject())
}
pub fn KeyguardManager::remove_keyguard_locked_state_listener_available() -> Bool {
  @JniRuntime.api_available(33)
}

let m_keyguard_manager__request_dismiss_keyguard : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/app/KeyguardManager", b"requestDismissKeyguard", b"(Landroid/app/Activity;Landroid/app/KeyguardManager$KeyguardDismissCallback;)V", false)
/// Requests that the Keyguard (lock screen) be dismissed if it is currently showing.
/// Docs: <https://developer.android.com/reference/android/app/KeyguardManager#requestDismissKeyguard(android.app.Activity,%20android.app.KeyguardManager.KeyguardDismissCallback)>
pub fn[T0 : IsActivity, T1 : IsKeyguardManager_KeyguardDismissCallback] KeyguardManager::request_dismiss_keyguard(self : KeyguardManager, activity : T0, callback : T1?) -> Unit {
  let args = m_keyguard_manager__request_dismiss_keyguard.borrow_args(2)
  let held0 = activity.as_activity().as_jobject()
  args.set_obj(0, held0)
  let held1 = match callback {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_keyguard_manager_keyguard_dismiss_callback().as_jobject()
  }
  args.set_obj(1, held1)
  m_keyguard_manager__request_dismiss_keyguard.invoke_void(self.0, args)
  m_keyguard_manager__request_dismiss_keyguard.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

pub fn[T : @JniRuntime.JavaObject] KeyguardManager::cast(obj : T) -> KeyguardManager? {
  @JniRuntime.cast(obj.as_jobject())
}

