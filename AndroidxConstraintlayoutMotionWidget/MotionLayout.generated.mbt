///|
/// java: androidx.constraintlayout.motion.widget.MotionLayout
/// shell: name only
pub struct MotionLayout(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MotionLayout with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MotionLayout with fn from_jobject(obj) {
  MotionLayout(obj)
}

///|
pub impl @JniRuntime.JavaObject for MotionLayout with fn static_class_name() {
  Some(b"androidx/constraintlayout/motion/widget/MotionLayout")
}

///|
pub impl Eq for MotionLayout with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MotionLayout with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MotionLayout with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MotionLayout with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MotionLayout with Eq::{equal, not_equal}

///|
pub extend MotionLayout with Hash::{hash_combine, hash}

///|
pub extend MotionLayout with Show::{output, to_string}

///|
pub impl @debug.Debug for MotionLayout with fn to_repr(self) {
  @debug.Repr::opaque_("MotionLayout", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend MotionLayout with @debug.Debug::{to_repr}

///|
pub(open) trait IsMotionLayout {
  fn as_motion_layout(Self) -> MotionLayout
}

///|
pub impl IsMotionLayout for MotionLayout with fn as_motion_layout(self) {
  self
}

///|
pub extend MotionLayout with IsMotionLayout::{as_motion_layout}
