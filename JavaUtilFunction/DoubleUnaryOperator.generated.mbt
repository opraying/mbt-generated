///|
/// java: java.util.function.DoubleUnaryOperator
/// shell: name only
pub struct DoubleUnaryOperator(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DoubleUnaryOperator with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DoubleUnaryOperator with fn from_jobject(
  obj,
) {
  DoubleUnaryOperator(obj)
}

///|
pub impl @JniRuntime.JavaObject for DoubleUnaryOperator with fn static_class_name() {
  Some(b"java/util/function/DoubleUnaryOperator")
}

///|
pub impl Eq for DoubleUnaryOperator with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DoubleUnaryOperator with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DoubleUnaryOperator with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DoubleUnaryOperator with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DoubleUnaryOperator with Eq::{equal, not_equal}

///|
pub extend DoubleUnaryOperator with Hash::{hash_combine, hash}

///|
pub extend DoubleUnaryOperator with Show::{output, to_string}

///|
pub impl @debug.Debug for DoubleUnaryOperator with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DoubleUnaryOperator",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DoubleUnaryOperator with @debug.Debug::{to_repr}

///|
pub(open) trait IsDoubleUnaryOperator {
  fn as_double_unary_operator(Self) -> DoubleUnaryOperator
}

///|
pub impl IsDoubleUnaryOperator for DoubleUnaryOperator with fn as_double_unary_operator(
  self,
) {
  self
}

///|
pub extend DoubleUnaryOperator with IsDoubleUnaryOperator::{
  as_double_unary_operator,
}
