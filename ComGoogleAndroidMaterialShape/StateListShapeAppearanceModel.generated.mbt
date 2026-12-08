///|
/// java: com.google.android.material.shape.StateListShapeAppearanceModel
/// shell: name only
pub struct StateListShapeAppearanceModel(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for StateListShapeAppearanceModel with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for StateListShapeAppearanceModel with fn from_jobject(
  obj,
) {
  StateListShapeAppearanceModel(obj)
}

///|
pub impl @JniRuntime.JavaObject for StateListShapeAppearanceModel with fn static_class_name() {
  Some(b"com/google/android/material/shape/StateListShapeAppearanceModel")
}

///|
pub impl Eq for StateListShapeAppearanceModel with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for StateListShapeAppearanceModel with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for StateListShapeAppearanceModel with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend StateListShapeAppearanceModel with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend StateListShapeAppearanceModel with Eq::{equal, not_equal}

///|
pub extend StateListShapeAppearanceModel with Hash::{hash_combine, hash}

///|
pub extend StateListShapeAppearanceModel with Show::{output, to_string}

///|
pub impl @debug.Debug for StateListShapeAppearanceModel with fn to_repr(self) {
  @debug.Repr::opaque_(
    "StateListShapeAppearanceModel",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend StateListShapeAppearanceModel with @debug.Debug::{to_repr}

///|
pub(open) trait IsStateListShapeAppearanceModel {
  fn as_state_list_shape_appearance_model(Self) -> StateListShapeAppearanceModel
}

///|
pub impl IsStateListShapeAppearanceModel for StateListShapeAppearanceModel with fn as_state_list_shape_appearance_model(
  self,
) {
  self
}

///|
pub extend StateListShapeAppearanceModel with IsStateListShapeAppearanceModel::{
  as_state_list_shape_appearance_model,
}

///|
pub impl IsShapeAppearance for StateListShapeAppearanceModel with fn as_shape_appearance(
  self,
) {
  ShapeAppearance::from_jobject(self.0)
}

///|
pub extend StateListShapeAppearanceModel with IsShapeAppearance::{
  as_shape_appearance,
}
