///|
/// A Session represents a group of threads with an inter-related workload such that hints for their performance should be considered as a unit.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/PerformanceHintManager.Session>
/// java: android.os.PerformanceHintManager$Session
pub struct PerformanceHintManager_Session(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PerformanceHintManager_Session with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PerformanceHintManager_Session with fn from_jobject(
  obj,
) {
  PerformanceHintManager_Session(obj)
}

///|
pub impl @JniRuntime.JavaObject for PerformanceHintManager_Session with fn static_class_name() {
  Some(b"android/os/PerformanceHintManager$Session")
}

///|
pub impl Eq for PerformanceHintManager_Session with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PerformanceHintManager_Session with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PerformanceHintManager_Session with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PerformanceHintManager_Session with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PerformanceHintManager_Session with Eq::{equal, not_equal}

///|
pub extend PerformanceHintManager_Session with Hash::{hash_combine, hash}

///|
pub extend PerformanceHintManager_Session with Show::{output, to_string}

///|
pub impl @debug.Debug for PerformanceHintManager_Session with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PerformanceHintManager_Session",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PerformanceHintManager_Session with @debug.Debug::{to_repr}

///|
pub(open) trait IsPerformanceHintManager_Session {
  fn as_performance_hint_manager_session(Self) -> PerformanceHintManager_Session
}

///|
pub impl IsPerformanceHintManager_Session for PerformanceHintManager_Session with fn as_performance_hint_manager_session(
  self,
) {
  self
}

///|
pub extend PerformanceHintManager_Session with IsPerformanceHintManager_Session::{
  as_performance_hint_manager_session,
}

///|
pub impl @JavaIo.IsCloseable for PerformanceHintManager_Session with fn as_closeable(
  self,
) {
  @JavaIo.Closeable::from_jobject(self.0)
}

///|
pub extend PerformanceHintManager_Session with @JavaIo.IsCloseable::{
  as_closeable,
}

///|
pub impl @JavaLang.IsAutoCloseable for PerformanceHintManager_Session with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend PerformanceHintManager_Session with @JavaLang.IsAutoCloseable::{
  as_auto_closeable,
}

///|
pub impl @JavaLang.IsObject for PerformanceHintManager_Session with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PerformanceHintManager_Session with @JavaLang.IsObject::{as_object}

///|
let m_performance_hint_manager_session__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/PerformanceHintManager$Session", b"close", b"()V", false,
)

///|
/// Ends the current hint session.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/PerformanceHintManager.Session#close()>
pub fn PerformanceHintManager_Session::close(
  self : PerformanceHintManager_Session,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_performance_hint_manager_session__close.invoke_void_0(self.0)
}

///|
pub fn PerformanceHintManager_Session::close_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_performance_hint_manager_session__finalize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/PerformanceHintManager$Session", b"finalize", b"()V", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/PerformanceHintManager.Session#finalize()>
pub fn PerformanceHintManager_Session::finalize(
  self : PerformanceHintManager_Session,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_performance_hint_manager_session__finalize.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
pub fn PerformanceHintManager_Session::finalize_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_performance_hint_manager_session__report_actual_work_duration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/PerformanceHintManager$Session", b"reportActualWorkDuration", b"(J)V",
  false,
)

///|
/// Reports the actual duration for the last cycle of work.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/PerformanceHintManager.Session#reportActualWorkDuration(long)>
pub fn PerformanceHintManager_Session::report_actual_work_duration(
  self : PerformanceHintManager_Session,
  actual_duration_nanos : Int64,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_performance_hint_manager_session__report_actual_work_duration.invoke_void_i64(
    self.0,
    actual_duration_nanos,
  )
}

///|
pub fn PerformanceHintManager_Session::report_actual_work_duration_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_performance_hint_manager_session__report_actual_work_duration_work_duration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/PerformanceHintManager$Session", b"reportActualWorkDuration", b"(Landroid/os/WorkDuration;)V",
  false,
)

///|
/// Reports the work duration for the last cycle of work.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/PerformanceHintManager.Session#reportActualWorkDuration(android.os.WorkDuration)>
pub fn[T : IsWorkDuration] PerformanceHintManager_Session::report_actual_work_duration_work_duration(
  self : PerformanceHintManager_Session,
  work_duration : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_performance_hint_manager_session__report_actual_work_duration_work_duration.invoke_void_obj(
    self.0,
    work_duration.as_work_duration().as_jobject(),
  )
}

///|
pub fn PerformanceHintManager_Session::report_actual_work_duration_work_duration_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_performance_hint_manager_session__set_prefer_power_efficiency : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/PerformanceHintManager$Session", b"setPreferPowerEfficiency", b"(Z)V",
  false,
)

///|
/// This tells the session that these threads can be safely scheduled to prefer power efficiency over performance.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/PerformanceHintManager.Session#setPreferPowerEfficiency(boolean)>
pub fn PerformanceHintManager_Session::set_prefer_power_efficiency(
  self : PerformanceHintManager_Session,
  enabled : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_performance_hint_manager_session__set_prefer_power_efficiency.invoke_void_bool(
    self.0,
    enabled,
  )
}

///|
pub fn PerformanceHintManager_Session::set_prefer_power_efficiency_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_performance_hint_manager_session__set_threads : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/PerformanceHintManager$Session", b"setThreads", b"([I)V", false,
)

///|
/// Set a list of threads to the performance hint session.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/PerformanceHintManager.Session#setThreads(int[])>
pub fn PerformanceHintManager_Session::set_threads(
  self : PerformanceHintManager_Session,
  tids : @JniRuntime.JIntArray,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_performance_hint_manager_session__set_threads.invoke_void_obj(
    self.0,
    tids.as_jobject(),
  )
}

///|
pub fn PerformanceHintManager_Session::set_threads_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_performance_hint_manager_session__update_target_work_duration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/PerformanceHintManager$Session", b"updateTargetWorkDuration", b"(J)V",
  false,
)

///|
/// Updates this session's target total duration for each cycle of work.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/PerformanceHintManager.Session#updateTargetWorkDuration(long)>
pub fn PerformanceHintManager_Session::update_target_work_duration(
  self : PerformanceHintManager_Session,
  target_duration_nanos : Int64,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_performance_hint_manager_session__update_target_work_duration.invoke_void_i64(
    self.0,
    target_duration_nanos,
  )
}

///|
pub fn PerformanceHintManager_Session::update_target_work_duration_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
pub fn[T : @JniRuntime.JavaObject] PerformanceHintManager_Session::cast(
  obj : T,
) -> PerformanceHintManager_Session? {
  @JniRuntime.cast(obj.as_jobject())
}
