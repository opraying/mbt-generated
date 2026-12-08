///|
/// java: androidx.coordinatorlayout.widget.CoordinatorLayout$LayoutParams
/// shell: name only
pub struct CoordinatorLayout_LayoutParams(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CoordinatorLayout_LayoutParams with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CoordinatorLayout_LayoutParams with fn from_jobject(
  obj,
) {
  CoordinatorLayout_LayoutParams(obj)
}

///|
pub impl @JniRuntime.JavaObject for CoordinatorLayout_LayoutParams with fn static_class_name() {
  Some(b"androidx/coordinatorlayout/widget/CoordinatorLayout$LayoutParams")
}

///|
pub impl Eq for CoordinatorLayout_LayoutParams with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CoordinatorLayout_LayoutParams with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CoordinatorLayout_LayoutParams with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CoordinatorLayout_LayoutParams with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CoordinatorLayout_LayoutParams with Eq::{equal, not_equal}

///|
pub extend CoordinatorLayout_LayoutParams with Hash::{hash_combine, hash}

///|
pub extend CoordinatorLayout_LayoutParams with Show::{output, to_string}

///|
pub impl @debug.Debug for CoordinatorLayout_LayoutParams with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CoordinatorLayout_LayoutParams",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CoordinatorLayout_LayoutParams with @debug.Debug::{to_repr}

///|
pub(open) trait IsCoordinatorLayout_LayoutParams {
  fn as_coordinator_layout_layout_params(Self) -> CoordinatorLayout_LayoutParams
}

///|
pub impl IsCoordinatorLayout_LayoutParams for CoordinatorLayout_LayoutParams with fn as_coordinator_layout_layout_params(
  self,
) {
  self
}

///|
pub extend CoordinatorLayout_LayoutParams with IsCoordinatorLayout_LayoutParams::{
  as_coordinator_layout_layout_params,
}
