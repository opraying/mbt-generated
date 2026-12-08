///|
/// java: com.google.android.material.shape.ShapeAppearance
/// shell: name only
pub struct ShapeAppearance(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ShapeAppearance with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ShapeAppearance with fn from_jobject(obj) {
  ShapeAppearance(obj)
}

///|
pub impl @JniRuntime.JavaObject for ShapeAppearance with fn static_class_name() {
  Some(b"com/google/android/material/shape/ShapeAppearance")
}

///|
pub impl Eq for ShapeAppearance with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ShapeAppearance with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ShapeAppearance with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ShapeAppearance with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ShapeAppearance with Eq::{equal, not_equal}

///|
pub extend ShapeAppearance with Hash::{hash_combine, hash}

///|
pub extend ShapeAppearance with Show::{output, to_string}

///|
pub impl @debug.Debug for ShapeAppearance with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ShapeAppearance",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ShapeAppearance with @debug.Debug::{to_repr}

///|
pub(open) trait IsShapeAppearance {
  fn as_shape_appearance(Self) -> ShapeAppearance
}

///|
pub impl IsShapeAppearance for ShapeAppearance with fn as_shape_appearance(self) {
  self
}

///|
pub extend ShapeAppearance with IsShapeAppearance::{as_shape_appearance}
