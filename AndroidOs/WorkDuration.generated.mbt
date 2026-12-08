///|
/// WorkDuration contains the measured time in nano seconds of the workload in each component, see `PerformanceHintManager.Session#reportActualWorkDuration(WorkDuration)`.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/WorkDuration>
/// java: android.os.WorkDuration
pub struct WorkDuration(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WorkDuration with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WorkDuration with fn from_jobject(obj) {
  WorkDuration(obj)
}

///|
pub impl @JniRuntime.JavaObject for WorkDuration with fn static_class_name() {
  Some(b"android/os/WorkDuration")
}

///|
pub impl Eq for WorkDuration with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WorkDuration with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WorkDuration with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WorkDuration with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WorkDuration with Eq::{equal, not_equal}

///|
pub extend WorkDuration with Hash::{hash_combine, hash}

///|
pub extend WorkDuration with Show::{output, to_string}

///|
pub impl @debug.Debug for WorkDuration with fn to_repr(self) {
  @debug.Repr::opaque_("WorkDuration", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend WorkDuration with @debug.Debug::{to_repr}

///|
pub(open) trait IsWorkDuration {
  fn as_work_duration(Self) -> WorkDuration
}

///|
pub impl IsWorkDuration for WorkDuration with fn as_work_duration(self) {
  self
}

///|
pub extend WorkDuration with IsWorkDuration::{as_work_duration}

///|
pub impl @JavaLang.IsObject for WorkDuration with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WorkDuration with @JavaLang.IsObject::{as_object}

///|
let m_work_duration__actual_cpu_duration_nanos : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/WorkDuration", b"getActualCpuDurationNanos", b"()J", false,
)

///|
/// Returns the actual CPU duration in nanoseconds.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/WorkDuration#getActualCpuDurationNanos()>
pub fn WorkDuration::actual_cpu_duration_nanos(
  self : WorkDuration,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_work_duration__actual_cpu_duration_nanos.invoke_i64_0(self.0)
  value
}

///|
pub fn WorkDuration::actual_cpu_duration_nanos_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_work_duration__actual_gpu_duration_nanos : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/WorkDuration", b"getActualGpuDurationNanos", b"()J", false,
)

///|
/// Returns the actual GPU duration in nanoseconds.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/WorkDuration#getActualGpuDurationNanos()>
pub fn WorkDuration::actual_gpu_duration_nanos(
  self : WorkDuration,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_work_duration__actual_gpu_duration_nanos.invoke_i64_0(self.0)
  value
}

///|
pub fn WorkDuration::actual_gpu_duration_nanos_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_work_duration__actual_total_duration_nanos : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/WorkDuration", b"getActualTotalDurationNanos", b"()J", false,
)

///|
/// Returns the actual total duration in nanoseconds.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/WorkDuration#getActualTotalDurationNanos()>
pub fn WorkDuration::actual_total_duration_nanos(
  self : WorkDuration,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_work_duration__actual_total_duration_nanos.invoke_i64_0(self.0)
  value
}

///|
pub fn WorkDuration::actual_total_duration_nanos_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_work_duration__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/WorkDuration", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/WorkDuration#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] WorkDuration::equals(
  self : WorkDuration,
  obj : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_work_duration__equals.invoke_bool_obj(
    self.0,
    obj.as_object().as_jobject(),
  )
  value
}

///|
pub fn WorkDuration::equals_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_work_duration__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/WorkDuration", b"hashCode", b"()I", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/WorkDuration#hashCode()>
pub fn WorkDuration::hash_code(
  self : WorkDuration,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_work_duration__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn WorkDuration::hash_code_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_work_duration__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/WorkDuration", b"<init>", b"()V", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/WorkDuration#WorkDuration()>
pub fn WorkDuration::new() -> WorkDuration raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let made = m_work_duration__new.invoke_new_0()
  match made {
    Some(obj) => WorkDuration::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WorkDuration::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn WorkDuration::new_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_work_duration__set_actual_cpu_duration_nanos : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/WorkDuration", b"setActualCpuDurationNanos", b"(J)V", false,
)

///|
/// Sets the actual CPU duration in nanoseconds.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/WorkDuration#setActualCpuDurationNanos(long)>
pub fn WorkDuration::set_actual_cpu_duration_nanos(
  self : WorkDuration,
  actual_cpu_duration_nanos : Int64,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_work_duration__set_actual_cpu_duration_nanos.invoke_void_i64(
    self.0,
    actual_cpu_duration_nanos,
  )
}

///|
pub fn WorkDuration::set_actual_cpu_duration_nanos_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_work_duration__set_actual_gpu_duration_nanos : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/WorkDuration", b"setActualGpuDurationNanos", b"(J)V", false,
)

///|
/// Sets the actual GPU duration in nanoseconds.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/WorkDuration#setActualGpuDurationNanos(long)>
pub fn WorkDuration::set_actual_gpu_duration_nanos(
  self : WorkDuration,
  actual_gpu_duration_nanos : Int64,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_work_duration__set_actual_gpu_duration_nanos.invoke_void_i64(
    self.0,
    actual_gpu_duration_nanos,
  )
}

///|
pub fn WorkDuration::set_actual_gpu_duration_nanos_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_work_duration__set_actual_total_duration_nanos : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/WorkDuration", b"setActualTotalDurationNanos", b"(J)V", false,
)

///|
/// Sets the actual total duration in nanoseconds.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/WorkDuration#setActualTotalDurationNanos(long)>
pub fn WorkDuration::set_actual_total_duration_nanos(
  self : WorkDuration,
  actual_total_duration_nanos : Int64,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_work_duration__set_actual_total_duration_nanos.invoke_void_i64(
    self.0,
    actual_total_duration_nanos,
  )
}

///|
pub fn WorkDuration::set_actual_total_duration_nanos_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_work_duration__set_work_period_start_timestamp_nanos : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/WorkDuration", b"setWorkPeriodStartTimestampNanos", b"(J)V", false,
)

///|
/// Sets the work period start timestamp in nanoseconds.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/WorkDuration#setWorkPeriodStartTimestampNanos(long)>
pub fn WorkDuration::set_work_period_start_timestamp_nanos(
  self : WorkDuration,
  work_period_start_timestamp_nanos : Int64,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_work_duration__set_work_period_start_timestamp_nanos.invoke_void_i64(
    self.0,
    work_period_start_timestamp_nanos,
  )
}

///|
pub fn WorkDuration::set_work_period_start_timestamp_nanos_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_work_duration__work_period_start_timestamp_nanos : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/WorkDuration", b"getWorkPeriodStartTimestampNanos", b"()J", false,
)

///|
/// Returns the work period start timestamp based in nanoseconds.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/WorkDuration#getWorkPeriodStartTimestampNanos()>
pub fn WorkDuration::work_period_start_timestamp_nanos(
  self : WorkDuration,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_work_duration__work_period_start_timestamp_nanos.invoke_i64_0(
    self.0,
  )
  value
}

///|
pub fn WorkDuration::work_period_start_timestamp_nanos_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
pub fn[T : @JniRuntime.JavaObject] WorkDuration::cast(obj : T) -> WorkDuration? {
  @JniRuntime.cast(obj.as_jobject())
}
