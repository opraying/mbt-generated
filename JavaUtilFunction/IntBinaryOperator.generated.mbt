///|
/// java: java.util.function.IntBinaryOperator
/// shell: name only
pub struct IntBinaryOperator(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for IntBinaryOperator with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for IntBinaryOperator with fn from_jobject(obj) {
  IntBinaryOperator(obj)
}

///|
pub impl @JniRuntime.JavaObject for IntBinaryOperator with fn static_class_name() {
  Some(b"java/util/function/IntBinaryOperator")
}

///|
pub impl Eq for IntBinaryOperator with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for IntBinaryOperator with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for IntBinaryOperator with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend IntBinaryOperator with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend IntBinaryOperator with Eq::{equal, not_equal}

///|
pub extend IntBinaryOperator with Hash::{hash_combine, hash}

///|
pub extend IntBinaryOperator with Show::{output, to_string}

///|
pub impl @debug.Debug for IntBinaryOperator with fn to_repr(self) {
  @debug.Repr::opaque_(
    "IntBinaryOperator",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend IntBinaryOperator with @debug.Debug::{to_repr}

///|
pub(open) trait IsIntBinaryOperator {
  fn as_int_binary_operator(Self) -> IntBinaryOperator
}

///|
pub impl IsIntBinaryOperator for IntBinaryOperator with fn as_int_binary_operator(
  self,
) {
  self
}

///|
pub extend IntBinaryOperator with IsIntBinaryOperator::{as_int_binary_operator}
