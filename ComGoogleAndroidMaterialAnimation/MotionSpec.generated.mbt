/// java: com.google.android.material.animation.MotionSpec
/// shell: name only
pub struct MotionSpec(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for MotionSpec with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for MotionSpec with from_jobject(obj) {
  MotionSpec(obj)
}

pub impl @JniRuntime.JavaObject for MotionSpec with static_class_name() {
  Some(b"com/google/android/material/animation/MotionSpec")
}

pub impl Eq for MotionSpec with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for MotionSpec with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for MotionSpec with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend MotionSpec with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend MotionSpec with Eq::{equal, not_equal}

pub extend MotionSpec with Hash::{hash_combine, hash}

pub extend MotionSpec with Show::{output, to_string}

pub impl @debug.Debug for MotionSpec with to_repr(self) {
  @debug.Repr::opaque_("MotionSpec", @debug.Repr::literal(self.0.to_string()))
}

pub extend MotionSpec with @debug.Debug::{to_repr}

pub(open) trait IsMotionSpec {
  as_motion_spec(Self) -> MotionSpec
}

pub impl IsMotionSpec for MotionSpec with as_motion_spec(self) {
  self
}

pub extend MotionSpec with IsMotionSpec::{as_motion_spec}

