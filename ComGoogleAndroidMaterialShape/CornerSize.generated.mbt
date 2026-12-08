///|
/// java: com.google.android.material.shape.CornerSize
/// shell: name only
pub struct CornerSize(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CornerSize with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CornerSize with fn from_jobject(obj) {
  CornerSize(obj)
}

///|
pub impl @JniRuntime.JavaObject for CornerSize with fn static_class_name() {
  Some(b"com/google/android/material/shape/CornerSize")
}

///|
pub impl Eq for CornerSize with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CornerSize with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CornerSize with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CornerSize with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CornerSize with Eq::{equal, not_equal}

///|
pub extend CornerSize with Hash::{hash_combine, hash}

///|
pub extend CornerSize with Show::{output, to_string}

///|
pub impl @debug.Debug for CornerSize with fn to_repr(self) {
  @debug.Repr::opaque_("CornerSize", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend CornerSize with @debug.Debug::{to_repr}

///|
pub(open) trait IsCornerSize {
  fn as_corner_size(Self) -> CornerSize
}

///|
pub impl IsCornerSize for CornerSize with fn as_corner_size(self) {
  self
}

///|
pub extend CornerSize with IsCornerSize::{as_corner_size}
