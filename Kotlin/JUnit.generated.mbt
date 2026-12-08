///|
/// java: kotlin.Unit
/// shell: name only
pub struct JUnit(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for JUnit with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for JUnit with fn from_jobject(obj) {
  JUnit(obj)
}

///|
pub impl @JniRuntime.JavaObject for JUnit with fn static_class_name() {
  Some(b"kotlin/Unit")
}

///|
pub impl Eq for JUnit with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for JUnit with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for JUnit with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend JUnit with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend JUnit with Eq::{equal, not_equal}

///|
pub extend JUnit with Hash::{hash_combine, hash}

///|
pub extend JUnit with Show::{output, to_string}

///|
pub impl @debug.Debug for JUnit with fn to_repr(self) {
  @debug.Repr::opaque_("JUnit", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend JUnit with @debug.Debug::{to_repr}

///|
pub(open) trait IsJUnit {
  fn as_j_unit(Self) -> JUnit
}

///|
pub impl IsJUnit for JUnit with fn as_j_unit(self) {
  self
}

///|
pub extend JUnit with IsJUnit::{as_j_unit}
