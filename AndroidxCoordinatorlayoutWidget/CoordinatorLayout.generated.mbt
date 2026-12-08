///|
/// java: androidx.coordinatorlayout.widget.CoordinatorLayout
/// shell: name only
pub struct CoordinatorLayout(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CoordinatorLayout with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CoordinatorLayout with fn from_jobject(obj) {
  CoordinatorLayout(obj)
}

///|
pub impl @JniRuntime.JavaObject for CoordinatorLayout with fn static_class_name() {
  Some(b"androidx/coordinatorlayout/widget/CoordinatorLayout")
}

///|
pub impl Eq for CoordinatorLayout with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CoordinatorLayout with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CoordinatorLayout with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CoordinatorLayout with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CoordinatorLayout with Eq::{equal, not_equal}

///|
pub extend CoordinatorLayout with Hash::{hash_combine, hash}

///|
pub extend CoordinatorLayout with Show::{output, to_string}

///|
pub impl @debug.Debug for CoordinatorLayout with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CoordinatorLayout",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CoordinatorLayout with @debug.Debug::{to_repr}

///|
pub(open) trait IsCoordinatorLayout {
  fn as_coordinator_layout(Self) -> CoordinatorLayout
}

///|
pub impl IsCoordinatorLayout for CoordinatorLayout with fn as_coordinator_layout(
  self,
) {
  self
}

///|
pub extend CoordinatorLayout with IsCoordinatorLayout::{as_coordinator_layout}
