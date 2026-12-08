///|
/// java: com.google.android.material.shape.ShapeAppearanceModel
/// shell: name only
pub struct ShapeAppearanceModel(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ShapeAppearanceModel with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ShapeAppearanceModel with fn from_jobject(
  obj,
) {
  ShapeAppearanceModel(obj)
}

///|
pub impl @JniRuntime.JavaObject for ShapeAppearanceModel with fn static_class_name() {
  Some(b"com/google/android/material/shape/ShapeAppearanceModel")
}

///|
pub impl Eq for ShapeAppearanceModel with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ShapeAppearanceModel with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ShapeAppearanceModel with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ShapeAppearanceModel with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ShapeAppearanceModel with Eq::{equal, not_equal}

///|
pub extend ShapeAppearanceModel with Hash::{hash_combine, hash}

///|
pub extend ShapeAppearanceModel with Show::{output, to_string}

///|
pub impl @debug.Debug for ShapeAppearanceModel with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ShapeAppearanceModel",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ShapeAppearanceModel with @debug.Debug::{to_repr}

///|
pub(open) trait IsShapeAppearanceModel {
  fn as_shape_appearance_model(Self) -> ShapeAppearanceModel
}

///|
pub impl IsShapeAppearanceModel for ShapeAppearanceModel with fn as_shape_appearance_model(
  self,
) {
  self
}

///|
pub extend ShapeAppearanceModel with IsShapeAppearanceModel::{
  as_shape_appearance_model,
}

///|
pub impl IsShapeAppearance for ShapeAppearanceModel with fn as_shape_appearance(
  self,
) {
  ShapeAppearance::from_jobject(self.0)
}

///|
pub extend ShapeAppearanceModel with IsShapeAppearance::{as_shape_appearance}
