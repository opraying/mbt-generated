///|
/// java: java.util.function.ToLongFunction
/// shell: name only
pub struct ToLongFunction[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for ToLongFunction[T] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for ToLongFunction[T] with fn from_jobject(
  obj,
) {
  ToLongFunction(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for ToLongFunction[T] with fn static_class_name() {
  Some(b"java/util/function/ToLongFunction")
}

///|
pub impl[T] Eq for ToLongFunction[T] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T] Hash for ToLongFunction[T] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for ToLongFunction[T] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ToLongFunction with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ToLongFunction with Eq::{equal, not_equal}

///|
pub extend ToLongFunction with Hash::{hash_combine, hash}

///|
pub extend ToLongFunction with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for ToLongFunction[T] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ToLongFunction",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ToLongFunction with @debug.Debug::{to_repr}

///|
pub(open) trait IsToLongFunction {
  fn as_to_long_function(Self) -> ToLongFunction[@JniRuntime.JObject]
}

///|
pub impl[T] IsToLongFunction for ToLongFunction[T] with fn as_to_long_function(
  self,
) {
  ToLongFunction::from_jobject(self.0)
}

///|
pub extend ToLongFunction with IsToLongFunction::{as_to_long_function}
