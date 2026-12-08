///|
/// java: androidx.constraintlayout.motion.widget.MotionScene
/// shell: name only
pub struct MotionScene(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MotionScene with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MotionScene with fn from_jobject(obj) {
  MotionScene(obj)
}

///|
pub impl @JniRuntime.JavaObject for MotionScene with fn static_class_name() {
  Some(b"androidx/constraintlayout/motion/widget/MotionScene")
}

///|
pub impl Eq for MotionScene with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MotionScene with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MotionScene with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MotionScene with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MotionScene with Eq::{equal, not_equal}

///|
pub extend MotionScene with Hash::{hash_combine, hash}

///|
pub extend MotionScene with Show::{output, to_string}

///|
pub impl @debug.Debug for MotionScene with fn to_repr(self) {
  @debug.Repr::opaque_("MotionScene", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend MotionScene with @debug.Debug::{to_repr}

///|
pub(open) trait IsMotionScene {
  fn as_motion_scene(Self) -> MotionScene
}

///|
pub impl IsMotionScene for MotionScene with fn as_motion_scene(self) {
  self
}

///|
pub extend MotionScene with IsMotionScene::{as_motion_scene}
