///|
/// java: java.time.Duration
/// shell: name only
pub struct Duration(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Duration with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Duration with fn from_jobject(obj) {
  Duration(obj)
}

///|
pub impl @JniRuntime.JavaObject for Duration with fn static_class_name() {
  Some(b"java/time/Duration")
}

///|
pub impl Eq for Duration with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Duration with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Duration with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Duration with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Duration with Eq::{equal, not_equal}

///|
pub extend Duration with Hash::{hash_combine, hash}

///|
pub extend Duration with Show::{output, to_string}

///|
pub impl @debug.Debug for Duration with fn to_repr(self) {
  @debug.Repr::opaque_("Duration", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Duration with @debug.Debug::{to_repr}

///|
pub(open) trait IsDuration {
  fn as_duration(Self) -> Duration
}

///|
pub impl IsDuration for Duration with fn as_duration(self) {
  self
}

///|
pub extend Duration with IsDuration::{as_duration}
