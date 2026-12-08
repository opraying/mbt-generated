///|
/// java: java.util.function.DoubleBinaryOperator
/// shell: name only
pub struct DoubleBinaryOperator(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DoubleBinaryOperator with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DoubleBinaryOperator with fn from_jobject(
  obj,
) {
  DoubleBinaryOperator(obj)
}

///|
pub impl @JniRuntime.JavaObject for DoubleBinaryOperator with fn static_class_name() {
  Some(b"java/util/function/DoubleBinaryOperator")
}

///|
pub impl Eq for DoubleBinaryOperator with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DoubleBinaryOperator with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DoubleBinaryOperator with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DoubleBinaryOperator with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DoubleBinaryOperator with Eq::{equal, not_equal}

///|
pub extend DoubleBinaryOperator with Hash::{hash_combine, hash}

///|
pub extend DoubleBinaryOperator with Show::{output, to_string}

///|
pub impl @debug.Debug for DoubleBinaryOperator with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DoubleBinaryOperator",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DoubleBinaryOperator with @debug.Debug::{to_repr}

///|
pub(open) trait IsDoubleBinaryOperator {
  fn as_double_binary_operator(Self) -> DoubleBinaryOperator
}

///|
pub impl IsDoubleBinaryOperator for DoubleBinaryOperator with fn as_double_binary_operator(
  self,
) {
  self
}

///|
pub extend DoubleBinaryOperator with IsDoubleBinaryOperator::{
  as_double_binary_operator,
}
