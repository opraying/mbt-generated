///|
/// java: androidx.constraintlayout.core.widgets.ConstraintWidgetContainer
/// shell: name only
pub struct ConstraintWidgetContainer(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ConstraintWidgetContainer with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ConstraintWidgetContainer with fn from_jobject(
  obj,
) {
  ConstraintWidgetContainer(obj)
}

///|
pub impl @JniRuntime.JavaObject for ConstraintWidgetContainer with fn static_class_name() {
  Some(b"androidx/constraintlayout/core/widgets/ConstraintWidgetContainer")
}

///|
pub impl Eq for ConstraintWidgetContainer with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ConstraintWidgetContainer with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ConstraintWidgetContainer with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ConstraintWidgetContainer with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ConstraintWidgetContainer with Eq::{equal, not_equal}

///|
pub extend ConstraintWidgetContainer with Hash::{hash_combine, hash}

///|
pub extend ConstraintWidgetContainer with Show::{output, to_string}

///|
pub impl @debug.Debug for ConstraintWidgetContainer with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ConstraintWidgetContainer",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ConstraintWidgetContainer with @debug.Debug::{to_repr}

///|
pub(open) trait IsConstraintWidgetContainer {
  fn as_constraint_widget_container(Self) -> ConstraintWidgetContainer
}

///|
pub impl IsConstraintWidgetContainer for ConstraintWidgetContainer with fn as_constraint_widget_container(
  self,
) {
  self
}

///|
pub extend ConstraintWidgetContainer with IsConstraintWidgetContainer::{
  as_constraint_widget_container,
}

///|
pub impl IsConstraintWidget for ConstraintWidgetContainer with fn as_constraint_widget(
  self,
) {
  ConstraintWidget::from_jobject(self.0)
}

///|
pub extend ConstraintWidgetContainer with IsConstraintWidget::{
  as_constraint_widget,
}

///|
pub impl IsWidgetContainer for ConstraintWidgetContainer with fn as_widget_container(
  self,
) {
  WidgetContainer::from_jobject(self.0)
}

///|
pub extend ConstraintWidgetContainer with IsWidgetContainer::{
  as_widget_container,
}
