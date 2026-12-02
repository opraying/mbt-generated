/// java: androidx.constraintlayout.core.widgets.ConstraintWidget
/// shell: name only
pub struct ConstraintWidget(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for ConstraintWidget with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for ConstraintWidget with from_jobject(obj) {
  ConstraintWidget(obj)
}

pub impl @JniRuntime.JavaObject for ConstraintWidget with static_class_name() {
  Some(b"androidx/constraintlayout/core/widgets/ConstraintWidget")
}

pub impl Eq for ConstraintWidget with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for ConstraintWidget with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for ConstraintWidget with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend ConstraintWidget with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend ConstraintWidget with Eq::{equal, not_equal}

pub extend ConstraintWidget with Hash::{hash_combine, hash}

pub extend ConstraintWidget with Show::{output, to_string}

pub impl @debug.Debug for ConstraintWidget with to_repr(self) {
  @debug.Repr::opaque_("ConstraintWidget", @debug.Repr::literal(self.0.to_string()))
}

pub extend ConstraintWidget with @debug.Debug::{to_repr}

pub(open) trait IsConstraintWidget {
  as_constraint_widget(Self) -> ConstraintWidget
}

pub impl IsConstraintWidget for ConstraintWidget with as_constraint_widget(self) {
  self
}

pub extend ConstraintWidget with IsConstraintWidget::{as_constraint_widget}

