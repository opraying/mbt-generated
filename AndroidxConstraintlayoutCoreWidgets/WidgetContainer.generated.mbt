/// java: androidx.constraintlayout.core.widgets.WidgetContainer
/// shell: name only
pub struct WidgetContainer(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for WidgetContainer with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for WidgetContainer with from_jobject(obj) {
  WidgetContainer(obj)
}

pub impl @JniRuntime.JavaObject for WidgetContainer with static_class_name() {
  Some(b"androidx/constraintlayout/core/widgets/WidgetContainer")
}

pub impl Eq for WidgetContainer with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for WidgetContainer with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for WidgetContainer with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend WidgetContainer with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend WidgetContainer with Eq::{equal, not_equal}

pub extend WidgetContainer with Hash::{hash_combine, hash}

pub extend WidgetContainer with Show::{output, to_string}

pub impl @debug.Debug for WidgetContainer with to_repr(self) {
  @debug.Repr::opaque_("WidgetContainer", @debug.Repr::literal(self.0.to_string()))
}

pub extend WidgetContainer with @debug.Debug::{to_repr}

pub(open) trait IsWidgetContainer {
  as_widget_container(Self) -> WidgetContainer
}

pub impl IsWidgetContainer for WidgetContainer with as_widget_container(self) {
  self
}

pub extend WidgetContainer with IsWidgetContainer::{as_widget_container}

pub impl IsConstraintWidget for WidgetContainer with as_constraint_widget(self) {
  ConstraintWidget::from_jobject(self.0)
}

pub extend WidgetContainer with IsConstraintWidget::{as_constraint_widget}

