///|
/// java: android.graphics.drawable.shapes.Shape
/// shell: name only
pub struct Shape(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Shape with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Shape with fn from_jobject(obj) {
  Shape(obj)
}

///|
pub impl @JniRuntime.JavaObject for Shape with fn static_class_name() {
  Some(b"android/graphics/drawable/shapes/Shape")
}

///|
pub impl Eq for Shape with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Shape with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Shape with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Shape with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Shape with Eq::{equal, not_equal}

///|
pub extend Shape with Hash::{hash_combine, hash}

///|
pub extend Shape with Show::{output, to_string}

///|
pub impl @debug.Debug for Shape with fn to_repr(self) {
  @debug.Repr::opaque_("Shape", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Shape with @debug.Debug::{to_repr}

///|
pub(open) trait IsShape {
  fn as_shape(Self) -> Shape
}

///|
pub impl IsShape for Shape with fn as_shape(self) {
  self
}

///|
pub extend Shape with IsShape::{as_shape}
