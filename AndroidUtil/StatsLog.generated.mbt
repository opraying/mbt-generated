///|
/// StatsLog provides an API for developers to send events to statsd.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/util/StatsLog>
/// java: android.util.StatsLog
pub struct StatsLog(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for StatsLog with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for StatsLog with fn from_jobject(obj) {
  StatsLog(obj)
}

///|
pub impl @JniRuntime.JavaObject for StatsLog with fn static_class_name() {
  Some(b"android/util/StatsLog")
}

///|
pub impl Eq for StatsLog with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for StatsLog with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for StatsLog with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend StatsLog with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend StatsLog with Eq::{equal, not_equal}

///|
pub extend StatsLog with Hash::{hash_combine, hash}

///|
pub extend StatsLog with Show::{output, to_string}

///|
pub impl @debug.Debug for StatsLog with fn to_repr(self) {
  @debug.Repr::opaque_("StatsLog", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend StatsLog with @debug.Debug::{to_repr}

///|
pub(open) trait IsStatsLog {
  fn as_stats_log(Self) -> StatsLog
}

///|
pub impl IsStatsLog for StatsLog with fn as_stats_log(self) {
  self
}

///|
pub extend StatsLog with IsStatsLog::{as_stats_log}

///|
pub impl @JavaLang.IsObject for StatsLog with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend StatsLog with @JavaLang.IsObject::{as_object}

///|
let m_stats_log__log_binary_push_state_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/StatsLog", b"logBinaryPushStateChanged", b"(Ljava/lang/String;JII[J)Z",
  true,
)

///|
/// Logs an event for binary push for module updates.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/util/StatsLog#logBinaryPushStateChanged(java.lang.String,%20long,%20int,%20int,%20long[])>
pub fn StatsLog::log_binary_push_state_changed(
  train_name : String,
  train_version_code : Int64,
  options : Int32,
  state : Int32,
  experiment_ids : @JniRuntime.JLongArray,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_stats_log__log_binary_push_state_changed.borrow_args(5)
  args.set_string(0, train_name)
  args.set_i64(1, train_version_code)
  args.set_i32(2, options)
  args.set_i32(3, state)
  let held4 = experiment_ids.as_jobject()
  args.set_obj(4, held4)
  let value = m_stats_log__log_binary_push_state_changed.invoke_static_bool(
    args,
  )
  args.drop_locals()
  m_stats_log__log_binary_push_state_changed.release_args()
  @JniRuntime.keepalive(held4)
  value
}

///|
pub fn StatsLog::log_binary_push_state_changed_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_stats_log__log_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/StatsLog", b"logEvent", b"(I)Z", true,
)

///|
/// Logs an event that does not represent a start or stop boundary.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/util/StatsLog#logEvent(int)>
pub fn StatsLog::log_event(label : Int32) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_stats_log__log_event.borrow_args(1)
  args.set_i32(0, label)
  let value = m_stats_log__log_event.invoke_static_bool(args)
  m_stats_log__log_event.release_args()
  value
}

///|
pub fn StatsLog::log_event_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_stats_log__log_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/StatsLog", b"logStart", b"(I)Z", true,
)

///|
/// Logs a start event.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/util/StatsLog#logStart(int)>
pub fn StatsLog::log_start(label : Int32) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_stats_log__log_start.borrow_args(1)
  args.set_i32(0, label)
  let value = m_stats_log__log_start.invoke_static_bool(args)
  m_stats_log__log_start.release_args()
  value
}

///|
pub fn StatsLog::log_start_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_stats_log__log_stop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/StatsLog", b"logStop", b"(I)Z", true,
)

///|
/// Logs a stop event.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/util/StatsLog#logStop(int)>
pub fn StatsLog::log_stop(label : Int32) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_stats_log__log_stop.borrow_args(1)
  args.set_i32(0, label)
  let value = m_stats_log__log_stop.invoke_static_bool(args)
  m_stats_log__log_stop.release_args()
  value
}

///|
pub fn StatsLog::log_stop_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
pub fn[T : @JniRuntime.JavaObject] StatsLog::cast(obj : T) -> StatsLog? {
  @JniRuntime.cast(obj.as_jobject())
}
