/// java: androidx.dynamicanimation.animation.Force
/// shell: name only
pub struct Force(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for Force with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for Force with from_jobject(obj) {
  Force(obj)
}

pub impl @JniRuntime.JavaObject for Force with static_class_name() {
  Some(b"androidx/dynamicanimation/animation/Force")
}

pub impl Eq for Force with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for Force with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for Force with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend Force with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend Force with Eq::{equal, not_equal}

pub extend Force with Hash::{hash_combine, hash}

pub extend Force with Show::{output, to_string}

pub impl @debug.Debug for Force with to_repr(self) {
  @debug.Repr::opaque_("Force", @debug.Repr::literal(self.0.to_string()))
}

pub extend Force with @debug.Debug::{to_repr}

pub(open) trait IsForce {
  as_force(Self) -> Force
}

pub impl IsForce for Force with as_force(self) {
  self
}

pub extend Force with IsForce::{as_force}

