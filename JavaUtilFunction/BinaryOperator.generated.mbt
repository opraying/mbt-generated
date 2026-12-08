///|
/// java: java.util.function.BinaryOperator
/// shell: name only
pub struct BinaryOperator[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for BinaryOperator[T] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for BinaryOperator[T] with fn from_jobject(
  obj,
) {
  BinaryOperator(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for BinaryOperator[T] with fn static_class_name() {
  Some(b"java/util/function/BinaryOperator")
}

///|
pub impl[T] Eq for BinaryOperator[T] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T] Hash for BinaryOperator[T] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for BinaryOperator[T] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BinaryOperator with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BinaryOperator with Eq::{equal, not_equal}

///|
pub extend BinaryOperator with Hash::{hash_combine, hash}

///|
pub extend BinaryOperator with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for BinaryOperator[T] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BinaryOperator",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BinaryOperator with @debug.Debug::{to_repr}

///|
pub(open) trait IsBinaryOperator {
  fn as_binary_operator(Self) -> BinaryOperator[@JniRuntime.JObject]
}

///|
pub impl[T] IsBinaryOperator for BinaryOperator[T] with fn as_binary_operator(
  self,
) {
  BinaryOperator::from_jobject(self.0)
}

///|
pub extend BinaryOperator with IsBinaryOperator::{as_binary_operator}

///|
pub impl[T] IsBiFunction for BinaryOperator[T] with fn as_bi_function(self) {
  BiFunction::from_jobject(self.0)
}

///|
pub extend BinaryOperator with IsBiFunction::{as_bi_function}
