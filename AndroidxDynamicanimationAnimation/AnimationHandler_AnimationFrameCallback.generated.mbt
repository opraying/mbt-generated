///|
/// java: androidx.dynamicanimation.animation.AnimationHandler$AnimationFrameCallback
/// shell: name only
pub struct AnimationHandler_AnimationFrameCallback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AnimationHandler_AnimationFrameCallback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AnimationHandler_AnimationFrameCallback with fn from_jobject(
  obj,
) {
  AnimationHandler_AnimationFrameCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for AnimationHandler_AnimationFrameCallback with fn static_class_name() {
  Some(
    b"androidx/dynamicanimation/animation/AnimationHandler$AnimationFrameCallback",
  )
}

///|
pub impl Eq for AnimationHandler_AnimationFrameCallback with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for AnimationHandler_AnimationFrameCallback with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AnimationHandler_AnimationFrameCallback with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AnimationHandler_AnimationFrameCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AnimationHandler_AnimationFrameCallback with Eq::{equal, not_equal}

///|
pub extend AnimationHandler_AnimationFrameCallback with Hash::{
  hash_combine,
  hash,
}

///|
pub extend AnimationHandler_AnimationFrameCallback with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for AnimationHandler_AnimationFrameCallback with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "AnimationHandler_AnimationFrameCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AnimationHandler_AnimationFrameCallback with @debug.Debug::{to_repr}

///|
pub(open) trait IsAnimationHandler_AnimationFrameCallback {
  fn as_animation_handler_animation_frame_callback(Self) -> AnimationHandler_AnimationFrameCallback
}

///|
pub impl IsAnimationHandler_AnimationFrameCallback for AnimationHandler_AnimationFrameCallback with fn as_animation_handler_animation_frame_callback(
  self,
) {
  self
}

///|
pub extend AnimationHandler_AnimationFrameCallback with IsAnimationHandler_AnimationFrameCallback::{
  as_animation_handler_animation_frame_callback,
}
