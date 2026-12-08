///|
/// A wake lock is a mechanism to indicate that your application needs to have the device stay on.
/// Docs: <https://developer.android.com/reference/android/os/PowerManager.WakeLock>
/// java: android.os.PowerManager$WakeLock
pub struct PowerManager_WakeLock(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PowerManager_WakeLock with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PowerManager_WakeLock with fn from_jobject(
  obj,
) {
  PowerManager_WakeLock(obj)
}

///|
pub impl @JniRuntime.JavaObject for PowerManager_WakeLock with fn static_class_name() {
  Some(b"android/os/PowerManager$WakeLock")
}

///|
pub impl Eq for PowerManager_WakeLock with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PowerManager_WakeLock with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PowerManager_WakeLock with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PowerManager_WakeLock with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PowerManager_WakeLock with Eq::{equal, not_equal}

///|
pub extend PowerManager_WakeLock with Hash::{hash_combine, hash}

///|
pub extend PowerManager_WakeLock with Show::{output, to_string}

///|
pub impl @debug.Debug for PowerManager_WakeLock with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PowerManager_WakeLock",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PowerManager_WakeLock with @debug.Debug::{to_repr}

///|
pub(open) trait IsPowerManager_WakeLock {
  fn as_power_manager_wake_lock(Self) -> PowerManager_WakeLock
}

///|
pub impl IsPowerManager_WakeLock for PowerManager_WakeLock with fn as_power_manager_wake_lock(
  self,
) {
  self
}

///|
pub extend PowerManager_WakeLock with IsPowerManager_WakeLock::{
  as_power_manager_wake_lock,
}

///|
pub impl @JavaLang.IsObject for PowerManager_WakeLock with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PowerManager_WakeLock with @JavaLang.IsObject::{as_object}

///|
let m_power_manager_wake_lock__acquire : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/PowerManager$WakeLock", b"acquire", b"()V", false,
)

///|
/// Acquires the wake lock.
/// Docs: <https://developer.android.com/reference/android/os/PowerManager.WakeLock#acquire()>
pub fn PowerManager_WakeLock::acquire(self : PowerManager_WakeLock) -> Unit {
  m_power_manager_wake_lock__acquire.invoke_void_0(self.0)
}

///|
let m_power_manager_wake_lock__acquire_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/PowerManager$WakeLock", b"acquire", b"(J)V", false,
)

///|
/// Acquires the wake lock with a timeout.
/// Docs: <https://developer.android.com/reference/android/os/PowerManager.WakeLock#acquire(long)>
pub fn PowerManager_WakeLock::acquire_long(
  self : PowerManager_WakeLock,
  timeout : Int64,
) -> Unit {
  m_power_manager_wake_lock__acquire_long.invoke_void_i64(self.0, timeout)
}

///|
let m_power_manager_wake_lock__finalize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/PowerManager$WakeLock", b"finalize", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/PowerManager.WakeLock#finalize()>
pub fn PowerManager_WakeLock::finalize(
  self : PowerManager_WakeLock,
) -> Unit raise @JniRuntime.JniError {
  m_power_manager_wake_lock__finalize.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_power_manager_wake_lock__is_held : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/PowerManager$WakeLock", b"isHeld", b"()Z", false,
)

///|
/// Returns true if the wake lock has been acquired but not yet released.
/// Docs: <https://developer.android.com/reference/android/os/PowerManager.WakeLock#isHeld()>
pub fn PowerManager_WakeLock::is_held(self : PowerManager_WakeLock) -> Bool {
  let value = m_power_manager_wake_lock__is_held.invoke_bool_0(self.0)
  value
}

///|
let m_power_manager_wake_lock__release : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/PowerManager$WakeLock", b"release", b"()V", false,
)

///|
/// Releases the wake lock.
/// Docs: <https://developer.android.com/reference/android/os/PowerManager.WakeLock#release()>
pub fn PowerManager_WakeLock::release(self : PowerManager_WakeLock) -> Unit {
  m_power_manager_wake_lock__release.invoke_void_0(self.0)
}

///|
let m_power_manager_wake_lock__release_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/PowerManager$WakeLock", b"release", b"(I)V", false,
)

///|
/// Releases the wake lock with flags to modify the release behavior.
/// Docs: <https://developer.android.com/reference/android/os/PowerManager.WakeLock#release(int)>
pub fn PowerManager_WakeLock::release_int(
  self : PowerManager_WakeLock,
  flags : Int32,
) -> Unit {
  m_power_manager_wake_lock__release_int.invoke_void_i32(self.0, flags)
}

///|
let m_power_manager_wake_lock__set_reference_counted : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/PowerManager$WakeLock", b"setReferenceCounted", b"(Z)V", false,
)

///|
/// Sets whether this WakeLock is reference counted.
/// Docs: <https://developer.android.com/reference/android/os/PowerManager.WakeLock#setReferenceCounted(boolean)>
pub fn PowerManager_WakeLock::set_reference_counted(
  self : PowerManager_WakeLock,
  value : Bool,
) -> Unit {
  m_power_manager_wake_lock__set_reference_counted.invoke_void_bool(
    self.0,
    value,
  )
}

///|
let m_power_manager_wake_lock__set_state_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/PowerManager$WakeLock", b"setStateListener", b"(Ljava/util/concurrent/Executor;Landroid/os/PowerManager$WakeLockStateListener;)V",
  false,
)

///|
/// Set the listener to get notified when the wakelock is enabled/disabled.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/PowerManager.WakeLock#setStateListener(java.util.concurrent.Executor,%20android.os.PowerManager.WakeLockStateListener)>
pub fn[
  T0 : @JavaUtilConcurrent.IsExecutor,
  T1 : IsPowerManager_WakeLockStateListener,
] PowerManager_WakeLock::set_state_listener(
  self : PowerManager_WakeLock,
  executor : T0,
  listener : T1?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let held1 = match listener {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_power_manager_wake_lock_state_listener().as_jobject()
  }
  m_power_manager_wake_lock__set_state_listener.invoke_void_obj_obj(
    self.0,
    executor.as_executor().as_jobject(),
    held1,
  )
}

///|
pub fn PowerManager_WakeLock::set_state_listener_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_power_manager_wake_lock__set_work_source : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/PowerManager$WakeLock", b"setWorkSource", b"(Landroid/os/WorkSource;)V",
  false,
)

///|
/// Sets the work source associated with the wake lock.
/// Docs: <https://developer.android.com/reference/android/os/PowerManager.WakeLock#setWorkSource(android.os.WorkSource)>
pub fn[T : IsWorkSource] PowerManager_WakeLock::set_work_source(
  self : PowerManager_WakeLock,
  ws : T,
) -> Unit {
  m_power_manager_wake_lock__set_work_source.invoke_void_obj(
    self.0,
    ws.as_work_source().as_jobject(),
  )
}

///|
let m_power_manager_wake_lock__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/PowerManager$WakeLock", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/PowerManager.WakeLock#toString()>
pub fn PowerManager_WakeLock::to_string_(
  self : PowerManager_WakeLock,
) -> String? {
  let value = m_power_manager_wake_lock__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] PowerManager_WakeLock::cast(
  obj : T,
) -> PowerManager_WakeLock? {
  @JniRuntime.cast(obj.as_jobject())
}
