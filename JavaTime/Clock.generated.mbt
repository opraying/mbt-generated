///|
/// java: java.time.Clock
/// shell: name only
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
  Some(b"java/time/Clock")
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
pub impl IsInstantSource for Clock with fn as_instant_source(self) {
  InstantSource::from_jobject(self.0)
}

///|
pub extend Clock with IsInstantSource::{as_instant_source}
