///|
/// The interface WorkManager uses to access to the current time.
/// Docs: <https://developer.android.com/reference/androidx/work/Clock>
/// java: androidx.work.Clock
pub struct Clock(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Clock with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Clock with fn from_jobject(obj) {
  Clock(obj)
}

///|
pub impl @JniRuntime.JavaObject for Clock with fn static_class_name() {
  Some(b"androidx/work/Clock")
}

///|
pub impl Eq for Clock with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Clock with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Clock with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Clock with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Clock with Eq::{equal, not_equal}

///|
pub extend Clock with Hash::{hash_combine, hash}

///|
pub extend Clock with Show::{output, to_string}

///|
pub impl @debug.Debug for Clock with fn to_repr(self) {
  @debug.Repr::opaque_("Clock", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Clock with @debug.Debug::{to_repr}

///|
pub(open) trait IsClock {
  fn as_clock(Self) -> Clock
}

///|
pub impl IsClock for Clock with fn as_clock(self) {
  self
}

///|
pub extend Clock with IsClock::{as_clock}

///|
pub impl @JavaLang.IsObject for Clock with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Clock with @JavaLang.IsObject::{as_object}

///|
let m_clock__current_time_millis : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Clock", b"currentTimeMillis", b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Clock#currentTimeMillis()>
pub fn Clock::current_time_millis(self : Clock) -> Int64 {
  let value = m_clock__current_time_millis.invoke_i64_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] Clock::cast(obj : T) -> Clock? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.work.Clock.currentTimeMillis`.
pub fn Clock::implement(
  current_time_millis : () -> Int64 raise?,
) -> Clock raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"androidx/work/Clock"], (
    __sig,
    _args,
  ) => {
    if __sig == "currentTimeMillis()J" {
      Some(@JniRuntime.box_long(current_time_millis()))
    } else {
      None
    }
  })
  Clock::from_jobject(__proxy)
}
