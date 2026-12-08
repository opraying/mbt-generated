///|
/// Core timekeeping facilities.
/// Docs: <https://developer.android.com/reference/android/os/SystemClock>
/// java: android.os.SystemClock
pub struct SystemClock(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SystemClock with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SystemClock with fn from_jobject(obj) {
  SystemClock(obj)
}

///|
pub impl @JniRuntime.JavaObject for SystemClock with fn static_class_name() {
  Some(b"android/os/SystemClock")
}

///|
pub impl Eq for SystemClock with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SystemClock with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SystemClock with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SystemClock with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SystemClock with Eq::{equal, not_equal}

///|
pub extend SystemClock with Hash::{hash_combine, hash}

///|
pub extend SystemClock with Show::{output, to_string}

///|
pub impl @debug.Debug for SystemClock with fn to_repr(self) {
  @debug.Repr::opaque_("SystemClock", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend SystemClock with @debug.Debug::{to_repr}

///|
pub(open) trait IsSystemClock {
  fn as_system_clock(Self) -> SystemClock
}

///|
pub impl IsSystemClock for SystemClock with fn as_system_clock(self) {
  self
}

///|
pub extend SystemClock with IsSystemClock::{as_system_clock}

///|
pub impl @JavaLang.IsObject for SystemClock with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SystemClock with @JavaLang.IsObject::{as_object}

///|
let m_system_clock__current_gnss_time_clock : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/SystemClock", b"currentGnssTimeClock", b"()Ljava/time/Clock;", true,
)

///|
/// Returns a `Clock` that starts at January 1, 1970 00:00:00.0 UTC, synchronized using the device's location provider.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/SystemClock#currentGnssTimeClock()>
pub fn SystemClock::current_gnss_time_clock() -> @JavaTime.Clock raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_system_clock__current_gnss_time_clock.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaTime.Clock::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaTime.Clock::from_jobject(obj)
  }
}

///|
pub fn SystemClock::current_gnss_time_clock_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_system_clock__current_network_time_clock : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/SystemClock", b"currentNetworkTimeClock", b"()Ljava/time/Clock;",
  true,
)

///|
/// Returns a `Clock` that starts at January 1, 1970 00:00:00.0 UTC, synchronized using a remote network source outside the device.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/SystemClock#currentNetworkTimeClock()>
pub fn SystemClock::current_network_time_clock() -> @JavaTime.Clock raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_system_clock__current_network_time_clock.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaTime.Clock::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaTime.Clock::from_jobject(obj)
  }
}

///|
pub fn SystemClock::current_network_time_clock_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_system_clock__current_thread_time_millis : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/SystemClock", b"currentThreadTimeMillis", b"()J", true,
)

///|
/// Returns milliseconds running in the current thread.
/// Docs: <https://developer.android.com/reference/android/os/SystemClock#currentThreadTimeMillis()>
pub fn SystemClock::current_thread_time_millis() -> Int64 {
  let value = m_system_clock__current_thread_time_millis.invoke_static_i64_0()
  value
}

///|
let m_system_clock__elapsed_realtime : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/SystemClock", b"elapsedRealtime", b"()J", true,
)

///|
/// Returns milliseconds since boot, including time spent in sleep.
/// Docs: <https://developer.android.com/reference/android/os/SystemClock#elapsedRealtime()>
pub fn SystemClock::elapsed_realtime() -> Int64 {
  let value = m_system_clock__elapsed_realtime.invoke_static_i64_0()
  value
}

///|
let m_system_clock__elapsed_realtime_nanos : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/SystemClock", b"elapsedRealtimeNanos", b"()J", true,
)

///|
/// Returns nanoseconds since boot, including time spent in sleep.
/// Docs: <https://developer.android.com/reference/android/os/SystemClock#elapsedRealtimeNanos()>
pub fn SystemClock::elapsed_realtime_nanos() -> Int64 {
  let value = m_system_clock__elapsed_realtime_nanos.invoke_static_i64_0()
  value
}

///|
let m_system_clock__set_current_time_millis : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/SystemClock", b"setCurrentTimeMillis", b"(J)Z", true,
)

///|
/// Sets the current wall time, in milliseconds.
/// Docs: <https://developer.android.com/reference/android/os/SystemClock#setCurrentTimeMillis(long)>
pub fn SystemClock::set_current_time_millis(millis : Int64) -> Bool {
  let args = m_system_clock__set_current_time_millis.borrow_args(1)
  args.set_i64(0, millis)
  let value = m_system_clock__set_current_time_millis.invoke_static_bool(args)
  m_system_clock__set_current_time_millis.release_args()
  value
}

///|
let m_system_clock__sleep : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/SystemClock", b"sleep", b"(J)V", true,
)

///|
/// Waits a given number of milliseconds (of uptimeMillis) before returning.
/// Docs: <https://developer.android.com/reference/android/os/SystemClock#sleep(long)>
pub fn SystemClock::sleep(ms : Int64) -> Unit {
  let args = m_system_clock__sleep.borrow_args(1)
  args.set_i64(0, ms)
  m_system_clock__sleep.invoke_static_void(args)
  m_system_clock__sleep.release_args()
}

///|
let m_system_clock__uptime_millis : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/SystemClock", b"uptimeMillis", b"()J", true,
)

///|
/// Returns milliseconds since boot, not counting time spent in deep sleep.
/// Docs: <https://developer.android.com/reference/android/os/SystemClock#uptimeMillis()>
pub fn SystemClock::uptime_millis() -> Int64 {
  let value = m_system_clock__uptime_millis.invoke_static_i64_0()
  value
}

///|
let m_system_clock__uptime_nanos : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/SystemClock", b"uptimeNanos", b"()J", true,
)

///|
/// Returns nanoseconds since boot, not counting time spent in deep sleep.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/SystemClock#uptimeNanos()>
pub fn SystemClock::uptime_nanos() -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_system_clock__uptime_nanos.invoke_static_i64_0()
  value
}

///|
pub fn SystemClock::uptime_nanos_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
pub fn[T : @JniRuntime.JavaObject] SystemClock::cast(obj : T) -> SystemClock? {
  @JniRuntime.cast(obj.as_jobject())
}
