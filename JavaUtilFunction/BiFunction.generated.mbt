///|
/// java: java.util.function.BiFunction
/// shell: name only
pub struct BiFunction[T, U, R](@JniRuntime.JObject)

///|
pub impl[T, U, R] @JniRuntime.JavaObject for BiFunction[T, U, R] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[T, U, R] @JniRuntime.JavaObject for BiFunction[T, U, R] with fn from_jobject(
  obj,
) {
  BiFunction(obj)
}

///|
pub impl[T, U, R] @JniRuntime.JavaObject for BiFunction[T, U, R] with fn static_class_name() {
  Some(b"java/util/function/BiFunction")
}

///|
pub impl[T, U, R] Eq for BiFunction[T, U, R] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T, U, R] Hash for BiFunction[T, U, R] with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T, U, R] Show for BiFunction[T, U, R] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BiFunction with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BiFunction with Eq::{equal, not_equal}

///|
pub extend BiFunction with Hash::{hash_combine, hash}

///|
pub extend BiFunction with Show::{output, to_string}

///|
pub impl[T, U, R] @debug.Debug for BiFunction[T, U, R] with fn to_repr(self) {
  @debug.Repr::opaque_("BiFunction", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend BiFunction with @debug.Debug::{to_repr}

///|
pub(open) trait IsBiFunction {
  fn as_bi_function(Self) -> BiFunction[
    @JniRuntime.JObject,
    @JniRuntime.JObject,
    @JniRuntime.JObject,
  ]
}

///|
pub impl[T, U, R] IsBiFunction for BiFunction[T, U, R] with fn as_bi_function(
  self,
) {
  BiFunction::from_jobject(self.0)
}

///|
pub extend BiFunction with IsBiFunction::{as_bi_function}
