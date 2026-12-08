///|
/// java: androidx.coordinatorlayout.widget.CoordinatorLayout$AttachedBehavior
/// shell: name only
pub struct CoordinatorLayout_AttachedBehavior(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CoordinatorLayout_AttachedBehavior with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CoordinatorLayout_AttachedBehavior with fn from_jobject(
  obj,
) {
  CoordinatorLayout_AttachedBehavior(obj)
}

///|
pub impl @JniRuntime.JavaObject for CoordinatorLayout_AttachedBehavior with fn static_class_name() {
  Some(b"androidx/coordinatorlayout/widget/CoordinatorLayout$AttachedBehavior")
}

///|
pub impl Eq for CoordinatorLayout_AttachedBehavior with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CoordinatorLayout_AttachedBehavior with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CoordinatorLayout_AttachedBehavior with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CoordinatorLayout_AttachedBehavior with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CoordinatorLayout_AttachedBehavior with Eq::{equal, not_equal}

///|
pub extend CoordinatorLayout_AttachedBehavior with Hash::{hash_combine, hash}

///|
pub extend CoordinatorLayout_AttachedBehavior with Show::{output, to_string}

///|
pub impl @debug.Debug for CoordinatorLayout_AttachedBehavior with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "CoordinatorLayout_AttachedBehavior",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CoordinatorLayout_AttachedBehavior with @debug.Debug::{to_repr}

///|
pub(open) trait IsCoordinatorLayout_AttachedBehavior {
  fn as_coordinator_layout_attached_behavior(Self) -> CoordinatorLayout_AttachedBehavior
}

///|
pub impl IsCoordinatorLayout_AttachedBehavior for CoordinatorLayout_AttachedBehavior with fn as_coordinator_layout_attached_behavior(
  self,
) {
  self
}

///|
pub extend CoordinatorLayout_AttachedBehavior with IsCoordinatorLayout_AttachedBehavior::{
  as_coordinator_layout_attached_behavior,
}
