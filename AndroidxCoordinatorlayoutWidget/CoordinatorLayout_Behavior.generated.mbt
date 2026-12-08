///|
/// java: androidx.coordinatorlayout.widget.CoordinatorLayout$Behavior
/// shell: name only
pub struct CoordinatorLayout_Behavior[V](@JniRuntime.JObject)

///|
pub impl[V] @JniRuntime.JavaObject for CoordinatorLayout_Behavior[V] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[V] @JniRuntime.JavaObject for CoordinatorLayout_Behavior[V] with fn from_jobject(
  obj,
) {
  CoordinatorLayout_Behavior(obj)
}

///|
pub impl[V] @JniRuntime.JavaObject for CoordinatorLayout_Behavior[V] with fn static_class_name() {
  Some(b"androidx/coordinatorlayout/widget/CoordinatorLayout$Behavior")
}

///|
pub impl[V] Eq for CoordinatorLayout_Behavior[V] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[V] Hash for CoordinatorLayout_Behavior[V] with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[V] Show for CoordinatorLayout_Behavior[V] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CoordinatorLayout_Behavior with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CoordinatorLayout_Behavior with Eq::{equal, not_equal}

///|
pub extend CoordinatorLayout_Behavior with Hash::{hash_combine, hash}

///|
pub extend CoordinatorLayout_Behavior with Show::{output, to_string}

///|
pub impl[V] @debug.Debug for CoordinatorLayout_Behavior[V] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CoordinatorLayout_Behavior",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CoordinatorLayout_Behavior with @debug.Debug::{to_repr}

///|
pub(open) trait IsCoordinatorLayout_Behavior {
  fn as_coordinator_layout_behavior(Self) -> CoordinatorLayout_Behavior[
    @JniRuntime.JObject,
  ]
}

///|
pub impl[V] IsCoordinatorLayout_Behavior for CoordinatorLayout_Behavior[V] with fn as_coordinator_layout_behavior(
  self,
) {
  CoordinatorLayout_Behavior::from_jobject(self.0)
}

///|
pub extend CoordinatorLayout_Behavior with IsCoordinatorLayout_Behavior::{
  as_coordinator_layout_behavior,
}
