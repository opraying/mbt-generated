///|
/// java: androidx.dynamicanimation.animation.SpringForce
/// shell: name only
pub struct SpringForce(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SpringForce with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SpringForce with fn from_jobject(obj) {
  SpringForce(obj)
}

///|
pub impl @JniRuntime.JavaObject for SpringForce with fn static_class_name() {
  Some(b"androidx/dynamicanimation/animation/SpringForce")
}

///|
pub impl Eq for SpringForce with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SpringForce with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SpringForce with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SpringForce with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SpringForce with Eq::{equal, not_equal}

///|
pub extend SpringForce with Hash::{hash_combine, hash}

///|
pub extend SpringForce with Show::{output, to_string}

///|
pub impl @debug.Debug for SpringForce with fn to_repr(self) {
  @debug.Repr::opaque_("SpringForce", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend SpringForce with @debug.Debug::{to_repr}

///|
pub(open) trait IsSpringForce {
  fn as_spring_force(Self) -> SpringForce
}

///|
pub impl IsSpringForce for SpringForce with fn as_spring_force(self) {
  self
}

///|
pub extend SpringForce with IsSpringForce::{as_spring_force}

///|
pub impl IsForce for SpringForce with fn as_force(self) {
  Force::from_jobject(self.0)
}

///|
pub extend SpringForce with IsForce::{as_force}
