///|
/// java: kotlin.jvm.functions.Function2
/// shell: name only
pub struct Function2[P1, P2, R](@JniRuntime.JObject)

///|
pub impl[P1, P2, R] @JniRuntime.JavaObject for Function2[P1, P2, R] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[P1, P2, R] @JniRuntime.JavaObject for Function2[P1, P2, R] with fn from_jobject(
  obj,
) {
  Function2(obj)
}

///|
pub impl[P1, P2, R] @JniRuntime.JavaObject for Function2[P1, P2, R] with fn static_class_name() {
  Some(b"kotlin/jvm/functions/Function2")
}

///|
pub impl[P1, P2, R] Eq for Function2[P1, P2, R] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[P1, P2, R] Hash for Function2[P1, P2, R] with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[P1, P2, R] Show for Function2[P1, P2, R] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Function2 with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Function2 with Eq::{equal, not_equal}

///|
pub extend Function2 with Hash::{hash_combine, hash}

///|
pub extend Function2 with Show::{output, to_string}

///|
pub impl[P1, P2, R] @debug.Debug for Function2[P1, P2, R] with fn to_repr(self) {
  @debug.Repr::opaque_("Function2", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Function2 with @debug.Debug::{to_repr}

///|
pub(open) trait IsFunction2 {
  fn as_function2(Self) -> Function2[
    @JniRuntime.JObject,
    @JniRuntime.JObject,
    @JniRuntime.JObject,
  ]
}

///|
pub impl[P1, P2, R] IsFunction2 for Function2[P1, P2, R] with fn as_function2(
  self,
) {
  Function2::from_jobject(self.0)
}

///|
pub extend Function2 with IsFunction2::{as_function2}
