///|
/// java: java.util.function.IntFunction
/// shell: name only
pub struct IntFunction[R](@JniRuntime.JObject)

///|
pub impl[R] @JniRuntime.JavaObject for IntFunction[R] with fn as_jobject(self) {
  self.0
}

///|
pub impl[R] @JniRuntime.JavaObject for IntFunction[R] with fn from_jobject(obj) {
  IntFunction(obj)
}

///|
pub impl[R] @JniRuntime.JavaObject for IntFunction[R] with fn static_class_name() {
  Some(b"java/util/function/IntFunction")
}

///|
pub impl[R] Eq for IntFunction[R] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[R] Hash for IntFunction[R] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[R] Show for IntFunction[R] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend IntFunction with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend IntFunction with Eq::{equal, not_equal}

///|
pub extend IntFunction with Hash::{hash_combine, hash}

///|
pub extend IntFunction with Show::{output, to_string}

///|
pub impl[R] @debug.Debug for IntFunction[R] with fn to_repr(self) {
  @debug.Repr::opaque_("IntFunction", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend IntFunction with @debug.Debug::{to_repr}

///|
pub(open) trait IsIntFunction {
  fn as_int_function(Self) -> IntFunction[@JniRuntime.JObject]
}

///|
pub impl[R] IsIntFunction for IntFunction[R] with fn as_int_function(self) {
  IntFunction::from_jobject(self.0)
}

///|
pub extend IntFunction with IsIntFunction::{as_int_function}
