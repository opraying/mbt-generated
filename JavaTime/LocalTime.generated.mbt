///|
/// java: java.time.LocalTime
/// shell: name only
pub struct LocalTime(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LocalTime with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LocalTime with fn from_jobject(obj) {
  LocalTime(obj)
}

///|
pub impl @JniRuntime.JavaObject for LocalTime with fn static_class_name() {
  Some(b"java/time/LocalTime")
}

///|
pub impl Eq for LocalTime with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LocalTime with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LocalTime with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LocalTime with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LocalTime with Eq::{equal, not_equal}

///|
pub extend LocalTime with Hash::{hash_combine, hash}

///|
pub extend LocalTime with Show::{output, to_string}

///|
pub impl @debug.Debug for LocalTime with fn to_repr(self) {
  @debug.Repr::opaque_("LocalTime", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend LocalTime with @debug.Debug::{to_repr}

///|
pub(open) trait IsLocalTime {
  fn as_local_time(Self) -> LocalTime
}

///|
pub impl IsLocalTime for LocalTime with fn as_local_time(self) {
  self
}

///|
pub extend LocalTime with IsLocalTime::{as_local_time}
