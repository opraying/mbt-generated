///|
/// java: androidx.constraintlayout.core.widgets.Barrier
/// shell: name only
pub struct Barrier(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Barrier with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Barrier with fn from_jobject(obj) {
  Barrier(obj)
}

///|
pub impl @JniRuntime.JavaObject for Barrier with fn static_class_name() {
  Some(b"androidx/constraintlayout/core/widgets/Barrier")
}

///|
pub impl Eq for Barrier with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Barrier with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Barrier with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Barrier with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Barrier with Eq::{equal, not_equal}

///|
pub extend Barrier with Hash::{hash_combine, hash}

///|
pub extend Barrier with Show::{output, to_string}

///|
pub impl @debug.Debug for Barrier with fn to_repr(self) {
  @debug.Repr::opaque_("Barrier", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Barrier with @debug.Debug::{to_repr}

///|
pub(open) trait IsBarrier {
  fn as_barrier(Self) -> Barrier
}

///|
pub impl IsBarrier for Barrier with fn as_barrier(self) {
  self
}

///|
pub extend Barrier with IsBarrier::{as_barrier}

///|
pub impl IsConstraintWidget for Barrier with fn as_constraint_widget(self) {
  ConstraintWidget::from_jobject(self.0)
}

///|
pub extend Barrier with IsConstraintWidget::{as_constraint_widget}

///|
pub impl IsHelper for Barrier with fn as_helper(self) {
  Helper::from_jobject(self.0)
}

///|
pub extend Barrier with IsHelper::{as_helper}

///|
pub impl IsHelperWidget for Barrier with fn as_helper_widget(self) {
  HelperWidget::from_jobject(self.0)
}

///|
pub extend Barrier with IsHelperWidget::{as_helper_widget}
