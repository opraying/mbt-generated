///|
/// java: com.google.android.material.shape.Shapeable
/// shell: name only
pub struct Shapeable(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Shapeable with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Shapeable with fn from_jobject(obj) {
  Shapeable(obj)
}

///|
pub impl @JniRuntime.JavaObject for Shapeable with fn static_class_name() {
  Some(b"com/google/android/material/shape/Shapeable")
}

///|
pub impl Eq for Shapeable with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Shapeable with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Shapeable with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Shapeable with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Shapeable with Eq::{equal, not_equal}

///|
pub extend Shapeable with Hash::{hash_combine, hash}

///|
pub extend Shapeable with Show::{output, to_string}

///|
pub impl @debug.Debug for Shapeable with fn to_repr(self) {
  @debug.Repr::opaque_("Shapeable", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Shapeable with @debug.Debug::{to_repr}

///|
pub(open) trait IsShapeable {
  fn as_shapeable(Self) -> Shapeable
}

///|
pub impl IsShapeable for Shapeable with fn as_shapeable(self) {
  self
}

///|
pub extend Shapeable with IsShapeable::{as_shapeable}
