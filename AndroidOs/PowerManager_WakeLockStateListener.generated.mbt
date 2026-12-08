///|
/// A listener interface to get notified when the wakelock is enabled/disabled.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/PowerManager.WakeLockStateListener>
/// java: android.os.PowerManager$WakeLockStateListener
pub struct PowerManager_WakeLockStateListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PowerManager_WakeLockStateListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PowerManager_WakeLockStateListener with fn from_jobject(
  obj,
) {
  PowerManager_WakeLockStateListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for PowerManager_WakeLockStateListener with fn static_class_name() {
  Some(b"android/os/PowerManager$WakeLockStateListener")
}

///|
pub impl Eq for PowerManager_WakeLockStateListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PowerManager_WakeLockStateListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PowerManager_WakeLockStateListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PowerManager_WakeLockStateListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PowerManager_WakeLockStateListener with Eq::{equal, not_equal}

///|
pub extend PowerManager_WakeLockStateListener with Hash::{hash_combine, hash}

///|
pub extend PowerManager_WakeLockStateListener with Show::{output, to_string}

///|
pub impl @debug.Debug for PowerManager_WakeLockStateListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "PowerManager_WakeLockStateListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PowerManager_WakeLockStateListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsPowerManager_WakeLockStateListener {
  fn as_power_manager_wake_lock_state_listener(Self) -> PowerManager_WakeLockStateListener
}

///|
pub impl IsPowerManager_WakeLockStateListener for PowerManager_WakeLockStateListener with fn as_power_manager_wake_lock_state_listener(
  self,
) {
  self
}

///|
pub extend PowerManager_WakeLockStateListener with IsPowerManager_WakeLockStateListener::{
  as_power_manager_wake_lock_state_listener,
}

///|
pub impl @JavaLang.IsObject for PowerManager_WakeLockStateListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PowerManager_WakeLockStateListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_power_manager_wake_lock_state_listener__on_state_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/PowerManager$WakeLockStateListener", b"onStateChanged", b"(Z)V", false,
)

///|
/// Frameworks could disable the wakelock because either device's power allowlist has changed, or the app's wakelock has exceeded its quota, or the app goes into cached state.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/PowerManager.WakeLockStateListener#onStateChanged(boolean)>
pub fn PowerManager_WakeLockStateListener::on_state_changed(
  self : PowerManager_WakeLockStateListener,
  enabled : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_power_manager_wake_lock_state_listener__on_state_changed.invoke_void_bool(
    self.0,
    enabled,
  )
}

///|
pub fn PowerManager_WakeLockStateListener::on_state_changed_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] PowerManager_WakeLockStateListener::cast(
  obj : T,
) -> PowerManager_WakeLockStateListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.os.PowerManager$WakeLockStateListener.onStateChanged`.
pub fn PowerManager_WakeLockStateListener::implement(
  on_state_changed : (Bool) -> Unit raise?,
) -> PowerManager_WakeLockStateListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/os/PowerManager$WakeLockStateListener"],
    (__sig, __args) => {
      if __sig == "onStateChanged(Z)V" && __args.length() >= 1 {
        let __a0 = @JniRuntime.unbox_bool(__args[0])
        on_state_changed(__a0)
        None
      } else {
        None
      }
    },
  )
  PowerManager_WakeLockStateListener::from_jobject(__proxy)
}
