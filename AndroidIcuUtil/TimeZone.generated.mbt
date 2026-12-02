/// java: android.icu.util.TimeZone
/// shell: name only
pub struct TimeZone(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for TimeZone with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for TimeZone with from_jobject(obj) {
  TimeZone(obj)
}

pub impl @JniRuntime.JavaObject for TimeZone with static_class_name() {
  Some(b"android/icu/util/TimeZone")
}

pub impl Eq for TimeZone with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for TimeZone with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for TimeZone with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend TimeZone with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend TimeZone with Eq::{equal, not_equal}

pub extend TimeZone with Hash::{hash_combine, hash}

pub extend TimeZone with Show::{output, to_string}

pub impl @debug.Debug for TimeZone with to_repr(self) {
  @debug.Repr::opaque_("TimeZone", @debug.Repr::literal(self.0.to_string()))
}

pub extend TimeZone with @debug.Debug::{to_repr}

pub(open) trait IsTimeZone {
  as_time_zone(Self) -> TimeZone
}

pub impl IsTimeZone for TimeZone with as_time_zone(self) {
  self
}

pub extend TimeZone with IsTimeZone::{as_time_zone}

pub impl IsFreezable for TimeZone with as_freezable(self) {
  Freezable::from_jobject(self.0)
}

pub extend TimeZone with IsFreezable::{as_freezable}

