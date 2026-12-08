///|
/// java: androidx.arch.core.util.Function
/// shell: name only
pub struct Function[I, O](@JniRuntime.JObject)

///|
pub impl[I, O] @JniRuntime.JavaObject for Function[I, O] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[I, O] @JniRuntime.JavaObject for Function[I, O] with fn from_jobject(
  obj,
) {
  Function(obj)
}

///|
pub impl[I, O] @JniRuntime.JavaObject for Function[I, O] with fn static_class_name() {
  Some(b"androidx/arch/core/util/Function")
}

///|
pub impl[I, O] Eq for Function[I, O] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[I, O] Hash for Function[I, O] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[I, O] Show for Function[I, O] with fn output(self, logger) {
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
pub impl[I, O] @debug.Debug for Function[I, O] with fn to_repr(self) {
  @debug.Repr::opaque_("Function", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Function with @debug.Debug::{to_repr}

///|
pub(open) trait IsFunction {
  fn as_function(Self) -> Function[@JniRuntime.JObject, @JniRuntime.JObject]
}

///|
pub impl[I, O] IsFunction for Function[I, O] with fn as_function(self) {
  Function::from_jobject(self.0)
}

///|
pub extend Function with IsFunction::{as_function}
