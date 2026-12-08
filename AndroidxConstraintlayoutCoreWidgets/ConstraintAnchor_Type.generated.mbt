///|
/// java: androidx.constraintlayout.core.widgets.ConstraintAnchor$Type
/// shell: name only
pub struct ConstraintAnchor_Type(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ConstraintAnchor_Type with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ConstraintAnchor_Type with fn from_jobject(
  obj,
) {
  ConstraintAnchor_Type(obj)
}

///|
pub impl @JniRuntime.JavaObject for ConstraintAnchor_Type with fn static_class_name() {
  Some(b"androidx/constraintlayout/core/widgets/ConstraintAnchor$Type")
}

///|
pub impl Eq for ConstraintAnchor_Type with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ConstraintAnchor_Type with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ConstraintAnchor_Type with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ConstraintAnchor_Type with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ConstraintAnchor_Type with Eq::{equal, not_equal}

///|
pub extend ConstraintAnchor_Type with Hash::{hash_combine, hash}

///|
pub extend ConstraintAnchor_Type with Show::{output, to_string}

///|
pub impl @debug.Debug for ConstraintAnchor_Type with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ConstraintAnchor_Type",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ConstraintAnchor_Type with @debug.Debug::{to_repr}

///|
pub(open) trait IsConstraintAnchor_Type {
  fn as_constraint_anchor_type(Self) -> ConstraintAnchor_Type
}

///|
pub impl IsConstraintAnchor_Type for ConstraintAnchor_Type with fn as_constraint_anchor_type(
  self,
) {
  self
}

///|
pub extend ConstraintAnchor_Type with IsConstraintAnchor_Type::{
  as_constraint_anchor_type,
}
