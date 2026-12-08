///|
/// java: com.google.android.material.shape.ShapeableDelegate
/// shell: name only
pub struct ShapeableDelegate(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ShapeableDelegate with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ShapeableDelegate with fn from_jobject(obj) {
  ShapeableDelegate(obj)
}

///|
pub impl @JniRuntime.JavaObject for ShapeableDelegate with fn static_class_name() {
  Some(b"com/google/android/material/shape/ShapeableDelegate")
}

///|
pub impl Eq for ShapeableDelegate with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ShapeableDelegate with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ShapeableDelegate with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ShapeableDelegate with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ShapeableDelegate with Eq::{equal, not_equal}

///|
pub extend ShapeableDelegate with Hash::{hash_combine, hash}

///|
pub extend ShapeableDelegate with Show::{output, to_string}

///|
pub impl @debug.Debug for ShapeableDelegate with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ShapeableDelegate",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ShapeableDelegate with @debug.Debug::{to_repr}

///|
pub(open) trait IsShapeableDelegate {
  fn as_shapeable_delegate(Self) -> ShapeableDelegate
}

///|
pub impl IsShapeableDelegate for ShapeableDelegate with fn as_shapeable_delegate(
  self,
) {
  self
}

///|
pub extend ShapeableDelegate with IsShapeableDelegate::{as_shapeable_delegate}
