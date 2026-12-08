///|
/// java: androidx.dynamicanimation.animation.SpringAnimation
/// shell: name only
pub struct SpringAnimation(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SpringAnimation with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SpringAnimation with fn from_jobject(obj) {
  SpringAnimation(obj)
}

///|
pub impl @JniRuntime.JavaObject for SpringAnimation with fn static_class_name() {
  Some(b"androidx/dynamicanimation/animation/SpringAnimation")
}

///|
pub impl Eq for SpringAnimation with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SpringAnimation with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SpringAnimation with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SpringAnimation with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SpringAnimation with Eq::{equal, not_equal}

///|
pub extend SpringAnimation with Hash::{hash_combine, hash}

///|
pub extend SpringAnimation with Show::{output, to_string}

///|
pub impl @debug.Debug for SpringAnimation with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SpringAnimation",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SpringAnimation with @debug.Debug::{to_repr}

///|
pub(open) trait IsSpringAnimation {
  fn as_spring_animation(Self) -> SpringAnimation
}

///|
pub impl IsSpringAnimation for SpringAnimation with fn as_spring_animation(self) {
  self
}

///|
pub extend SpringAnimation with IsSpringAnimation::{as_spring_animation}

///|
pub impl IsAnimationHandler_AnimationFrameCallback for SpringAnimation with fn as_animation_handler_animation_frame_callback(
  self,
) {
  AnimationHandler_AnimationFrameCallback::from_jobject(self.0)
}

///|
pub extend SpringAnimation with IsAnimationHandler_AnimationFrameCallback::{
  as_animation_handler_animation_frame_callback,
}

///|
pub impl IsDynamicAnimation for SpringAnimation with fn as_dynamic_animation(
  self,
) {
  DynamicAnimation::from_jobject(self.0)
}

///|
pub extend SpringAnimation with IsDynamicAnimation::{as_dynamic_animation}
