///|
/// java: androidx.constraintlayout.core.widgets.VirtualLayout
/// shell: name only
pub struct VirtualLayout(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for VirtualLayout with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for VirtualLayout with fn from_jobject(obj) {
  VirtualLayout(obj)
}

///|
pub impl @JniRuntime.JavaObject for VirtualLayout with fn static_class_name() {
  Some(b"androidx/constraintlayout/core/widgets/VirtualLayout")
}

///|
pub impl Eq for VirtualLayout with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for VirtualLayout with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for VirtualLayout with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend VirtualLayout with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend VirtualLayout with Eq::{equal, not_equal}

///|
pub extend VirtualLayout with Hash::{hash_combine, hash}

///|
pub extend VirtualLayout with Show::{output, to_string}

///|
pub impl @debug.Debug for VirtualLayout with fn to_repr(self) {
  @debug.Repr::opaque_(
    "VirtualLayout",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend VirtualLayout with @debug.Debug::{to_repr}

///|
pub(open) trait IsVirtualLayout {
  fn as_virtual_layout(Self) -> VirtualLayout
}

///|
pub impl IsVirtualLayout for VirtualLayout with fn as_virtual_layout(self) {
  self
}

///|
pub extend VirtualLayout with IsVirtualLayout::{as_virtual_layout}

///|
pub impl IsConstraintWidget for VirtualLayout with fn as_constraint_widget(self) {
  ConstraintWidget::from_jobject(self.0)
}

///|
pub extend VirtualLayout with IsConstraintWidget::{as_constraint_widget}

///|
pub impl IsHelper for VirtualLayout with fn as_helper(self) {
  Helper::from_jobject(self.0)
}

///|
pub extend VirtualLayout with IsHelper::{as_helper}

///|
pub impl IsHelperWidget for VirtualLayout with fn as_helper_widget(self) {
  HelperWidget::from_jobject(self.0)
}

///|
pub extend VirtualLayout with IsHelperWidget::{as_helper_widget}
