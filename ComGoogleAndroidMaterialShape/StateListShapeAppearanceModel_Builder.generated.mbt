///|
/// java: com.google.android.material.shape.StateListShapeAppearanceModel$Builder
/// shell: name only
pub struct StateListShapeAppearanceModel_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for StateListShapeAppearanceModel_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for StateListShapeAppearanceModel_Builder with fn from_jobject(
  obj,
) {
  StateListShapeAppearanceModel_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for StateListShapeAppearanceModel_Builder with fn static_class_name() {
  Some(
    b"com/google/android/material/shape/StateListShapeAppearanceModel$Builder",
  )
}

///|
pub impl Eq for StateListShapeAppearanceModel_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for StateListShapeAppearanceModel_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for StateListShapeAppearanceModel_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend StateListShapeAppearanceModel_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend StateListShapeAppearanceModel_Builder with Eq::{equal, not_equal}

///|
pub extend StateListShapeAppearanceModel_Builder with Hash::{hash_combine, hash}

///|
pub extend StateListShapeAppearanceModel_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for StateListShapeAppearanceModel_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "StateListShapeAppearanceModel_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend StateListShapeAppearanceModel_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsStateListShapeAppearanceModel_Builder {
  fn as_state_list_shape_appearance_model_builder(Self) -> StateListShapeAppearanceModel_Builder
}

///|
pub impl IsStateListShapeAppearanceModel_Builder for StateListShapeAppearanceModel_Builder with fn as_state_list_shape_appearance_model_builder(
  self,
) {
  self
}

///|
pub extend StateListShapeAppearanceModel_Builder with IsStateListShapeAppearanceModel_Builder::{
  as_state_list_shape_appearance_model_builder,
}
