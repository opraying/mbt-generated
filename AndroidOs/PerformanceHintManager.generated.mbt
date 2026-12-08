///|
/// The PerformanceHintManager allows apps to send performance hint to system.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/PerformanceHintManager>
/// java: android.os.PerformanceHintManager
pub struct PerformanceHintManager(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PerformanceHintManager with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PerformanceHintManager with fn from_jobject(
  obj,
) {
  PerformanceHintManager(obj)
}

///|
pub impl @JniRuntime.JavaObject for PerformanceHintManager with fn static_class_name() {
  Some(b"android/os/PerformanceHintManager")
}

///|
pub impl Eq for PerformanceHintManager with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PerformanceHintManager with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PerformanceHintManager with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PerformanceHintManager with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PerformanceHintManager with Eq::{equal, not_equal}

///|
pub extend PerformanceHintManager with Hash::{hash_combine, hash}

///|
pub extend PerformanceHintManager with Show::{output, to_string}

///|
pub impl @debug.Debug for PerformanceHintManager with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PerformanceHintManager",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PerformanceHintManager with @debug.Debug::{to_repr}

///|
pub(open) trait IsPerformanceHintManager {
  fn as_performance_hint_manager(Self) -> PerformanceHintManager
}

///|
pub impl IsPerformanceHintManager for PerformanceHintManager with fn as_performance_hint_manager(
  self,
) {
  self
}

///|
pub extend PerformanceHintManager with IsPerformanceHintManager::{
  as_performance_hint_manager,
}

///|
pub impl @JavaLang.IsObject for PerformanceHintManager with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PerformanceHintManager with @JavaLang.IsObject::{as_object}

///|
let m_performance_hint_manager__create_hint_session : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/PerformanceHintManager", b"createHintSession", b"([IJ)Landroid/os/PerformanceHintManager$Session;",
  false,
)

///|
/// Creates a `Session` for the given set of threads and sets their initial target work duration.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/PerformanceHintManager#createHintSession(int[],%20long)>
pub fn PerformanceHintManager::create_hint_session(
  self : PerformanceHintManager,
  tids : @JniRuntime.JIntArray,
  initial_target_work_duration_nanos : Int64,
) -> PerformanceHintManager_Session? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_performance_hint_manager__create_hint_session.borrow_args(2)
  let held0 = tids.as_jobject()
  args.set_obj(0, held0)
  args.set_i64(1, initial_target_work_duration_nanos)
  let value = m_performance_hint_manager__create_hint_session.invoke_obj(
    self.0,
    args,
  )
  m_performance_hint_manager__create_hint_session.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(PerformanceHintManager_Session::from_jobject(obj))
  }
}

///|
pub fn PerformanceHintManager::create_hint_session_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_performance_hint_manager__preferred_update_rate_nanos : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/PerformanceHintManager", b"getPreferredUpdateRateNanos", b"()J", false,
)

///|
/// Get preferred update rate information for this device.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/PerformanceHintManager#getPreferredUpdateRateNanos()>
pub fn PerformanceHintManager::preferred_update_rate_nanos(
  self : PerformanceHintManager,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_performance_hint_manager__preferred_update_rate_nanos.invoke_i64_0(
    self.0,
  )
  value
}

///|
pub fn PerformanceHintManager::preferred_update_rate_nanos_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
pub fn[T : @JniRuntime.JavaObject] PerformanceHintManager::cast(
  obj : T,
) -> PerformanceHintManager? {
  @JniRuntime.cast(obj.as_jobject())
}
