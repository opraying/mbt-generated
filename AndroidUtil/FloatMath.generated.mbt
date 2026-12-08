///|
/// Math routines similar to those found in `java.lang.Math`.
/// Docs: <https://developer.android.com/reference/android/util/FloatMath>
/// java: android.util.FloatMath
pub struct FloatMath(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FloatMath with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FloatMath with fn from_jobject(obj) {
  FloatMath(obj)
}

///|
pub impl @JniRuntime.JavaObject for FloatMath with fn static_class_name() {
  Some(b"android/util/FloatMath")
}

///|
pub impl Eq for FloatMath with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FloatMath with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FloatMath with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FloatMath with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FloatMath with Eq::{equal, not_equal}

///|
pub extend FloatMath with Hash::{hash_combine, hash}

///|
pub extend FloatMath with Show::{output, to_string}

///|
pub impl @debug.Debug for FloatMath with fn to_repr(self) {
  @debug.Repr::opaque_("FloatMath", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend FloatMath with @debug.Debug::{to_repr}

///|
pub(open) trait IsFloatMath {
  fn as_float_math(Self) -> FloatMath
}

///|
pub impl IsFloatMath for FloatMath with fn as_float_math(self) {
  self
}

///|
pub extend FloatMath with IsFloatMath::{as_float_math}

///|
pub impl @JavaLang.IsObject for FloatMath with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FloatMath with @JavaLang.IsObject::{as_object}

///|
pub fn[T : @JniRuntime.JavaObject] FloatMath::cast(obj : T) -> FloatMath? {
  @JniRuntime.cast(obj.as_jobject())
}
