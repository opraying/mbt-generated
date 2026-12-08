///|
/// java: kotlin.jvm.functions.Function1
/// shell: name only
pub struct Function1[P1, R](@JniRuntime.JObject)

///|
pub impl[P1, R] @JniRuntime.JavaObject for Function1[P1, R] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[P1, R] @JniRuntime.JavaObject for Function1[P1, R] with fn from_jobject(
  obj,
) {
  Function1(obj)
}

///|
pub impl[P1, R] @JniRuntime.JavaObject for Function1[P1, R] with fn static_class_name() {
  Some(b"kotlin/jvm/functions/Function1")
}

///|
pub impl[P1, R] Eq for Function1[P1, R] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[P1, R] Hash for Function1[P1, R] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[P1, R] Show for Function1[P1, R] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Function1 with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Function1 with Eq::{equal, not_equal}

///|
pub extend Function1 with Hash::{hash_combine, hash}

///|
pub extend Function1 with Show::{output, to_string}

///|
pub impl[P1, R] @debug.Debug for Function1[P1, R] with fn to_repr(self) {
  @debug.Repr::opaque_("Function1", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Function1 with @debug.Debug::{to_repr}

///|
pub(open) trait IsFunction1 {
  fn as_function1(Self) -> Function1[@JniRuntime.JObject, @JniRuntime.JObject]
}

///|
pub impl[P1, R] IsFunction1 for Function1[P1, R] with fn as_function1(self) {
  Function1::from_jobject(self.0)
}

///|
pub extend Function1 with IsFunction1::{as_function1}
