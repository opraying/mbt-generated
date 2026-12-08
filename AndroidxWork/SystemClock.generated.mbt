///|
/// A default clock that returns the real time from the Java System clock.
/// Docs: <https://developer.android.com/reference/androidx/work/SystemClock>
/// java: androidx.work.SystemClock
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
  Some(b"androidx/work/SystemClock")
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
pub impl IsClock for SystemClock with fn as_clock(self) {
  Clock::from_jobject(self.0)
}

///|
pub extend SystemClock with IsClock::{as_clock}

///|
pub impl @JavaLang.IsObject for SystemClock with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SystemClock with @JavaLang.IsObject::{as_object}

///|
let m_system_clock__current_time_millis : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/SystemClock", b"currentTimeMillis", b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/SystemClock#currentTimeMillis()>
pub fn SystemClock::current_time_millis(self : SystemClock) -> Int64 {
  let value = m_system_clock__current_time_millis.invoke_i64_0(self.0)
  value
}

///|
let m_system_clock__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/SystemClock", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/SystemClock#SystemClock()>
pub fn SystemClock::new() -> SystemClock {
  let made = m_system_clock__new.invoke_new_0()
  match made {
    Some(obj) => SystemClock::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SystemClock::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] SystemClock::cast(obj : T) -> SystemClock? {
  @JniRuntime.cast(obj.as_jobject())
}
