///|
/// java: java.util.function.UnaryOperator
/// shell: name only
pub struct UnaryOperator[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for UnaryOperator[T] with fn as_jobject(self) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for UnaryOperator[T] with fn from_jobject(
  obj,
) {
  UnaryOperator(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for UnaryOperator[T] with fn static_class_name() {
  Some(b"java/util/function/UnaryOperator")
}

///|
pub impl[T] Eq for UnaryOperator[T] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T] Hash for UnaryOperator[T] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for UnaryOperator[T] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UnaryOperator with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UnaryOperator with Eq::{equal, not_equal}

///|
pub extend UnaryOperator with Hash::{hash_combine, hash}

///|
pub extend UnaryOperator with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for UnaryOperator[T] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "UnaryOperator",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend UnaryOperator with @debug.Debug::{to_repr}

///|
pub(open) trait IsUnaryOperator {
  fn as_unary_operator(Self) -> UnaryOperator[@JniRuntime.JObject]
}

///|
pub impl[T] IsUnaryOperator for UnaryOperator[T] with fn as_unary_operator(self) {
  UnaryOperator::from_jobject(self.0)
}

///|
pub extend UnaryOperator with IsUnaryOperator::{as_unary_operator}

///|
pub impl[T] IsFunction for UnaryOperator[T] with fn as_function(self) {
  Function::from_jobject(self.0)
}

///|
pub extend UnaryOperator with IsFunction::{as_function}
