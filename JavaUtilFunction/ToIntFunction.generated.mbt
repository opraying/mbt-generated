///|
/// java: java.util.function.ToIntFunction
/// shell: name only
pub struct ToIntFunction[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for ToIntFunction[T] with fn as_jobject(self) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for ToIntFunction[T] with fn from_jobject(
  obj,
) {
  ToIntFunction(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for ToIntFunction[T] with fn static_class_name() {
  Some(b"java/util/function/ToIntFunction")
}

///|
pub impl[T] Eq for ToIntFunction[T] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T] Hash for ToIntFunction[T] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for ToIntFunction[T] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ToIntFunction with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ToIntFunction with Eq::{equal, not_equal}

///|
pub extend ToIntFunction with Hash::{hash_combine, hash}

///|
pub extend ToIntFunction with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for ToIntFunction[T] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ToIntFunction",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ToIntFunction with @debug.Debug::{to_repr}

///|
pub(open) trait IsToIntFunction {
  fn as_to_int_function(Self) -> ToIntFunction[@JniRuntime.JObject]
}

///|
pub impl[T] IsToIntFunction for ToIntFunction[T] with fn as_to_int_function(
  self,
) {
  ToIntFunction::from_jobject(self.0)
}

///|
pub extend ToIntFunction with IsToIntFunction::{as_to_int_function}
