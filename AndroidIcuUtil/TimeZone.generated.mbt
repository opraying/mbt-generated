///|
/// java: android.icu.util.TimeZone
/// shell: name only
pub struct TimeZone(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TimeZone with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TimeZone with fn from_jobject(obj) {
  TimeZone(obj)
}

///|
pub impl @JniRuntime.JavaObject for TimeZone with fn static_class_name() {
  Some(b"android/icu/util/TimeZone")
}

///|
pub impl Eq for TimeZone with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TimeZone with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TimeZone with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TimeZone with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TimeZone with Eq::{equal, not_equal}

///|
pub extend TimeZone with Hash::{hash_combine, hash}

///|
pub extend TimeZone with Show::{output, to_string}

///|
pub impl @debug.Debug for TimeZone with fn to_repr(self) {
  @debug.Repr::opaque_("TimeZone", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend TimeZone with @debug.Debug::{to_repr}

///|
pub(open) trait IsTimeZone {
  fn as_time_zone(Self) -> TimeZone
}

///|
pub impl IsTimeZone for TimeZone with fn as_time_zone(self) {
  self
}

///|
pub extend TimeZone with IsTimeZone::{as_time_zone}

///|
pub impl IsFreezable for TimeZone with fn as_freezable(self) {
  Freezable::from_jobject(self.0)
}

///|
pub extend TimeZone with IsFreezable::{as_freezable}
