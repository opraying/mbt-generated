///|
/// java: androidx.dynamicanimation.animation.DynamicAnimation
/// shell: name only
pub struct DynamicAnimation[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for DynamicAnimation[T] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for DynamicAnimation[T] with fn from_jobject(
  obj,
) {
  DynamicAnimation(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for DynamicAnimation[T] with fn static_class_name() {
  Some(b"androidx/dynamicanimation/animation/DynamicAnimation")
}

///|
pub impl[T] Eq for DynamicAnimation[T] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T] Hash for DynamicAnimation[T] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for DynamicAnimation[T] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DynamicAnimation with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DynamicAnimation with Eq::{equal, not_equal}

///|
pub extend DynamicAnimation with Hash::{hash_combine, hash}

///|
pub extend DynamicAnimation with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for DynamicAnimation[T] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DynamicAnimation",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DynamicAnimation with @debug.Debug::{to_repr}

///|
pub(open) trait IsDynamicAnimation {
  fn as_dynamic_animation(Self) -> DynamicAnimation[@JniRuntime.JObject]
}

///|
pub impl[T] IsDynamicAnimation for DynamicAnimation[T] with fn as_dynamic_animation(
  self,
) {
  DynamicAnimation::from_jobject(self.0)
}

///|
pub extend DynamicAnimation with IsDynamicAnimation::{as_dynamic_animation}

///|
pub impl[T] IsAnimationHandler_AnimationFrameCallback for DynamicAnimation[T] with fn as_animation_handler_animation_frame_callback(
  self,
) {
  AnimationHandler_AnimationFrameCallback::from_jobject(self.0)
}

///|
pub extend DynamicAnimation with IsAnimationHandler_AnimationFrameCallback::{
  as_animation_handler_animation_frame_callback,
}
