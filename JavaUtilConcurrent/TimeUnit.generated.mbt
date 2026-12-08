///|
/// java: java.util.concurrent.TimeUnit
/// shell: name only
pub struct TimeUnit(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TimeUnit with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TimeUnit with fn from_jobject(obj) {
  TimeUnit(obj)
}

///|
pub impl @JniRuntime.JavaObject for TimeUnit with fn static_class_name() {
  Some(b"java/util/concurrent/TimeUnit")
}

///|
pub impl Eq for TimeUnit with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TimeUnit with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TimeUnit with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TimeUnit with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TimeUnit with Eq::{equal, not_equal}

///|
pub extend TimeUnit with Hash::{hash_combine, hash}

///|
pub extend TimeUnit with Show::{output, to_string}

///|
pub impl @debug.Debug for TimeUnit with fn to_repr(self) {
  @debug.Repr::opaque_("TimeUnit", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend TimeUnit with @debug.Debug::{to_repr}

///|
pub(open) trait IsTimeUnit {
  fn as_time_unit(Self) -> TimeUnit
}

///|
pub impl IsTimeUnit for TimeUnit with fn as_time_unit(self) {
  self
}

///|
pub extend TimeUnit with IsTimeUnit::{as_time_unit}
