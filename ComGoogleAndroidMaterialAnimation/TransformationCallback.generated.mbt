/// java: com.google.android.material.animation.TransformationCallback
/// shell: name only
pub struct TransformationCallback[T](@JniRuntime.JObject)

pub impl[T] @JniRuntime.JavaObject for TransformationCallback[T] with as_jobject(self) {
  self.0
}

pub impl[T] @JniRuntime.JavaObject for TransformationCallback[T] with from_jobject(obj) {
  TransformationCallback(obj)
}

pub impl[T] @JniRuntime.JavaObject for TransformationCallback[T] with static_class_name() {
  Some(b"com/google/android/material/animation/TransformationCallback")
}

pub impl[T] Eq for TransformationCallback[T] with equal(self, other) {
  self.0 == other.0
}

pub impl[T] Hash for TransformationCallback[T] with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl[T] Show for TransformationCallback[T] with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend TransformationCallback with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend TransformationCallback with Eq::{equal, not_equal}

pub extend TransformationCallback with Hash::{hash_combine, hash}

pub extend TransformationCallback with Show::{output, to_string}

pub impl[T] @debug.Debug for TransformationCallback[T] with to_repr(self) {
  @debug.Repr::opaque_("TransformationCallback", @debug.Repr::literal(self.0.to_string()))
}

pub extend TransformationCallback with @debug.Debug::{to_repr}

pub(open) trait IsTransformationCallback {
  as_transformation_callback(Self) -> TransformationCallback[@JniRuntime.JObject]
}

pub impl[T] IsTransformationCallback for TransformationCallback[T] with as_transformation_callback(self) {
  TransformationCallback::from_jobject(self.0)
}

pub extend TransformationCallback with IsTransformationCallback::{as_transformation_callback}

