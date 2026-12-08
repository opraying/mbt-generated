///|
/// java: com.google.android.material.behavior.SwipeDismissBehavior
/// shell: name only
pub struct SwipeDismissBehavior[V](@JniRuntime.JObject)

///|
pub impl[V] @JniRuntime.JavaObject for SwipeDismissBehavior[V] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[V] @JniRuntime.JavaObject for SwipeDismissBehavior[V] with fn from_jobject(
  obj,
) {
  SwipeDismissBehavior(obj)
}

///|
pub impl[V] @JniRuntime.JavaObject for SwipeDismissBehavior[V] with fn static_class_name() {
  Some(b"com/google/android/material/behavior/SwipeDismissBehavior")
}

///|
pub impl[V] Eq for SwipeDismissBehavior[V] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[V] Hash for SwipeDismissBehavior[V] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[V] Show for SwipeDismissBehavior[V] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SwipeDismissBehavior with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SwipeDismissBehavior with Eq::{equal, not_equal}

///|
pub extend SwipeDismissBehavior with Hash::{hash_combine, hash}

///|
pub extend SwipeDismissBehavior with Show::{output, to_string}

///|
pub impl[V] @debug.Debug for SwipeDismissBehavior[V] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SwipeDismissBehavior",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SwipeDismissBehavior with @debug.Debug::{to_repr}

///|
pub(open) trait IsSwipeDismissBehavior {
  fn as_swipe_dismiss_behavior(Self) -> SwipeDismissBehavior[
    @JniRuntime.JObject,
  ]
}

///|
pub impl[V] IsSwipeDismissBehavior for SwipeDismissBehavior[V] with fn as_swipe_dismiss_behavior(
  self,
) {
  SwipeDismissBehavior::from_jobject(self.0)
}

///|
pub extend SwipeDismissBehavior with IsSwipeDismissBehavior::{
  as_swipe_dismiss_behavior,
}
