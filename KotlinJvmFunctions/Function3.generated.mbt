///|
/// java: kotlin.jvm.functions.Function3
/// shell: name only
pub struct Function3[P1, P2, P3, R](@JniRuntime.JObject)

///|
pub impl[P1, P2, P3, R] @JniRuntime.JavaObject for Function3[P1, P2, P3, R] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[P1, P2, P3, R] @JniRuntime.JavaObject for Function3[P1, P2, P3, R] with fn from_jobject(
  obj,
) {
  Function3(obj)
}

///|
pub impl[P1, P2, P3, R] @JniRuntime.JavaObject for Function3[P1, P2, P3, R] with fn static_class_name() {
  Some(b"kotlin/jvm/functions/Function3")
}

///|
pub impl[P1, P2, P3, R] Eq for Function3[P1, P2, P3, R] with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl[P1, P2, P3, R] Hash for Function3[P1, P2, P3, R] with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[P1, P2, P3, R] Show for Function3[P1, P2, P3, R] with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Function3 with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Function3 with Eq::{equal, not_equal}

///|
pub extend Function3 with Hash::{hash_combine, hash}

///|
pub extend Function3 with Show::{output, to_string}

///|
pub impl[P1, P2, P3, R] @debug.Debug for Function3[P1, P2, P3, R] with fn to_repr(
  self,
) {
  @debug.Repr::opaque_("Function3", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Function3 with @debug.Debug::{to_repr}

///|
pub(open) trait IsFunction3 {
  fn as_function3(Self) -> Function3[
    @JniRuntime.JObject,
    @JniRuntime.JObject,
    @JniRuntime.JObject,
    @JniRuntime.JObject,
  ]
}

///|
pub impl[P1, P2, P3, R] IsFunction3 for Function3[P1, P2, P3, R] with fn as_function3(
  self,
) {
  Function3::from_jobject(self.0)
}

///|
pub extend Function3 with IsFunction3::{as_function3}
