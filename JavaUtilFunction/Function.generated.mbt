///|
/// java: java.util.function.Function
/// shell: name only
pub struct Function[T, R](@JniRuntime.JObject)

///|
pub impl[T, R] @JniRuntime.JavaObject for Function[T, R] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[T, R] @JniRuntime.JavaObject for Function[T, R] with fn from_jobject(
  obj,
) {
  Function(obj)
}

///|
pub impl[T, R] @JniRuntime.JavaObject for Function[T, R] with fn static_class_name() {
  Some(b"java/util/function/Function")
}

///|
pub impl[T, R] Eq for Function[T, R] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T, R] Hash for Function[T, R] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T, R] Show for Function[T, R] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Function with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Function with Eq::{equal, not_equal}

///|
pub extend Function with Hash::{hash_combine, hash}

///|
pub extend Function with Show::{output, to_string}

///|
pub impl[T, R] @debug.Debug for Function[T, R] with fn to_repr(self) {
  @debug.Repr::opaque_("Function", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Function with @debug.Debug::{to_repr}

///|
pub(open) trait IsFunction {
  fn as_function(Self) -> Function[@JniRuntime.JObject, @JniRuntime.JObject]
}

///|
pub impl[T, R] IsFunction for Function[T, R] with fn as_function(self) {
  Function::from_jobject(self.0)
}

///|
pub extend Function with IsFunction::{as_function}
