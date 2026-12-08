///|
/// java: androidx.constraintlayout.core.widgets.HelperWidget
/// shell: name only
pub struct HelperWidget(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for HelperWidget with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for HelperWidget with fn from_jobject(obj) {
  HelperWidget(obj)
}

///|
pub impl @JniRuntime.JavaObject for HelperWidget with fn static_class_name() {
  Some(b"androidx/constraintlayout/core/widgets/HelperWidget")
}

///|
pub impl Eq for HelperWidget with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for HelperWidget with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for HelperWidget with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend HelperWidget with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend HelperWidget with Eq::{equal, not_equal}

///|
pub extend HelperWidget with Hash::{hash_combine, hash}

///|
pub extend HelperWidget with Show::{output, to_string}

///|
pub impl @debug.Debug for HelperWidget with fn to_repr(self) {
  @debug.Repr::opaque_("HelperWidget", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend HelperWidget with @debug.Debug::{to_repr}

///|
pub(open) trait IsHelperWidget {
  fn as_helper_widget(Self) -> HelperWidget
}

///|
pub impl IsHelperWidget for HelperWidget with fn as_helper_widget(self) {
  self
}

///|
pub extend HelperWidget with IsHelperWidget::{as_helper_widget}

///|
pub impl IsConstraintWidget for HelperWidget with fn as_constraint_widget(self) {
  ConstraintWidget::from_jobject(self.0)
}

///|
pub extend HelperWidget with IsConstraintWidget::{as_constraint_widget}

///|
pub impl IsHelper for HelperWidget with fn as_helper(self) {
  Helper::from_jobject(self.0)
}

///|
pub extend HelperWidget with IsHelper::{as_helper}
