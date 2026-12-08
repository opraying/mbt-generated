///|
/// java: androidx.dynamicanimation.animation.FloatPropertyCompat
/// shell: name only
pub struct FloatPropertyCompat[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for FloatPropertyCompat[T] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for FloatPropertyCompat[T] with fn from_jobject(
  obj,
) {
  FloatPropertyCompat(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for FloatPropertyCompat[T] with fn static_class_name() {
  Some(b"androidx/dynamicanimation/animation/FloatPropertyCompat")
}

///|
pub impl[T] Eq for FloatPropertyCompat[T] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T] Hash for FloatPropertyCompat[T] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for FloatPropertyCompat[T] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FloatPropertyCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FloatPropertyCompat with Eq::{equal, not_equal}

///|
pub extend FloatPropertyCompat with Hash::{hash_combine, hash}

///|
pub extend FloatPropertyCompat with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for FloatPropertyCompat[T] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "FloatPropertyCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend FloatPropertyCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsFloatPropertyCompat {
  fn as_float_property_compat(Self) -> FloatPropertyCompat[@JniRuntime.JObject]
}

///|
pub impl[T] IsFloatPropertyCompat for FloatPropertyCompat[T] with fn as_float_property_compat(
  self,
) {
  FloatPropertyCompat::from_jobject(self.0)
}

///|
pub extend FloatPropertyCompat with IsFloatPropertyCompat::{
  as_float_property_compat,
}
