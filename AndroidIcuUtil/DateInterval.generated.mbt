///|
/// java: android.icu.util.DateInterval
/// shell: name only
pub struct DateInterval(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DateInterval with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DateInterval with fn from_jobject(obj) {
  DateInterval(obj)
}

///|
pub impl @JniRuntime.JavaObject for DateInterval with fn static_class_name() {
  Some(b"android/icu/util/DateInterval")
}

///|
pub impl Eq for DateInterval with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DateInterval with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DateInterval with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DateInterval with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DateInterval with Eq::{equal, not_equal}

///|
pub extend DateInterval with Hash::{hash_combine, hash}

///|
pub extend DateInterval with Show::{output, to_string}

///|
pub impl @debug.Debug for DateInterval with fn to_repr(self) {
  @debug.Repr::opaque_("DateInterval", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend DateInterval with @debug.Debug::{to_repr}

///|
pub(open) trait IsDateInterval {
  fn as_date_interval(Self) -> DateInterval
}

///|
pub impl IsDateInterval for DateInterval with fn as_date_interval(self) {
  self
}

///|
pub extend DateInterval with IsDateInterval::{as_date_interval}
