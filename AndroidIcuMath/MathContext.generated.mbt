///|
/// java: android.icu.math.MathContext
/// shell: name only
pub struct MathContext(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MathContext with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MathContext with fn from_jobject(obj) {
  MathContext(obj)
}

///|
pub impl @JniRuntime.JavaObject for MathContext with fn static_class_name() {
  Some(b"android/icu/math/MathContext")
}

///|
pub impl Eq for MathContext with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MathContext with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MathContext with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MathContext with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MathContext with Eq::{equal, not_equal}

///|
pub extend MathContext with Hash::{hash_combine, hash}

///|
pub extend MathContext with Show::{output, to_string}

///|
pub impl @debug.Debug for MathContext with fn to_repr(self) {
  @debug.Repr::opaque_("MathContext", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend MathContext with @debug.Debug::{to_repr}

///|
pub(open) trait IsMathContext {
  fn as_math_context(Self) -> MathContext
}

///|
pub impl IsMathContext for MathContext with fn as_math_context(self) {
  self
}

///|
pub extend MathContext with IsMathContext::{as_math_context}
