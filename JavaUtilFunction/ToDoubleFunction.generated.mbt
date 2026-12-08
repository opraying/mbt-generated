///|
/// java: java.util.function.ToDoubleFunction
/// shell: name only
pub struct ToDoubleFunction[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for ToDoubleFunction[T] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for ToDoubleFunction[T] with fn from_jobject(
  obj,
) {
  ToDoubleFunction(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for ToDoubleFunction[T] with fn static_class_name() {
  Some(b"java/util/function/ToDoubleFunction")
}

///|
pub impl[T] Eq for ToDoubleFunction[T] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T] Hash for ToDoubleFunction[T] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for ToDoubleFunction[T] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ToDoubleFunction with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ToDoubleFunction with Eq::{equal, not_equal}

///|
pub extend ToDoubleFunction with Hash::{hash_combine, hash}

///|
pub extend ToDoubleFunction with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for ToDoubleFunction[T] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ToDoubleFunction",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ToDoubleFunction with @debug.Debug::{to_repr}

///|
pub(open) trait IsToDoubleFunction {
  fn as_to_double_function(Self) -> ToDoubleFunction[@JniRuntime.JObject]
}

///|
pub impl[T] IsToDoubleFunction for ToDoubleFunction[T] with fn as_to_double_function(
  self,
) {
  ToDoubleFunction::from_jobject(self.0)
}

///|
pub extend ToDoubleFunction with IsToDoubleFunction::{as_to_double_function}
