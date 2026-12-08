///|
/// java: android.icu.util.Calendar
/// shell: name only
pub struct Calendar(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Calendar with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Calendar with fn from_jobject(obj) {
  Calendar(obj)
}

///|
pub impl @JniRuntime.JavaObject for Calendar with fn static_class_name() {
  Some(b"android/icu/util/Calendar")
}

///|
pub impl Eq for Calendar with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Calendar with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Calendar with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Calendar with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Calendar with Eq::{equal, not_equal}

///|
pub extend Calendar with Hash::{hash_combine, hash}

///|
pub extend Calendar with Show::{output, to_string}

///|
pub impl @debug.Debug for Calendar with fn to_repr(self) {
  @debug.Repr::opaque_("Calendar", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Calendar with @debug.Debug::{to_repr}

///|
pub(open) trait IsCalendar {
  fn as_calendar(Self) -> Calendar
}

///|
pub impl IsCalendar for Calendar with fn as_calendar(self) {
  self
}

///|
pub extend Calendar with IsCalendar::{as_calendar}
