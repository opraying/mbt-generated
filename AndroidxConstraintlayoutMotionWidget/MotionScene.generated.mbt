/// java: androidx.constraintlayout.motion.widget.MotionScene
/// shell: name only
pub struct MotionScene(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for MotionScene with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for MotionScene with from_jobject(obj) {
  MotionScene(obj)
}

pub impl @JniRuntime.JavaObject for MotionScene with static_class_name() {
  Some(b"androidx/constraintlayout/motion/widget/MotionScene")
}

pub impl Eq for MotionScene with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for MotionScene with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for MotionScene with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend MotionScene with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend MotionScene with Eq::{equal, not_equal}

pub extend MotionScene with Hash::{hash_combine, hash}

pub extend MotionScene with Show::{output, to_string}

pub impl @debug.Debug for MotionScene with to_repr(self) {
  @debug.Repr::opaque_("MotionScene", @debug.Repr::literal(self.0.to_string()))
}

pub extend MotionScene with @debug.Debug::{to_repr}

pub(open) trait IsMotionScene {
  as_motion_scene(Self) -> MotionScene
}

pub impl IsMotionScene for MotionScene with as_motion_scene(self) {
  self
}

pub extend MotionScene with IsMotionScene::{as_motion_scene}

