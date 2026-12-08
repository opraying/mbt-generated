///|
/// java: kotlin.jvm.functions.Function4
/// shell: name only
pub struct Function4[P1, P2, P3, P4, R](@JniRuntime.JObject)

///|
pub impl[P1, P2, P3, P4, R] @JniRuntime.JavaObject for Function4[
  P1,
  P2,
  P3,
  P4,
  R,
] with fn as_jobject(self) {
  self.0
}

///|
pub impl[P1, P2, P3, P4, R] @JniRuntime.JavaObject for Function4[
  P1,
  P2,
  P3,
  P4,
  R,
] with fn from_jobject(obj) {
  Function4(obj)
}

///|
pub impl[P1, P2, P3, P4, R] @JniRuntime.JavaObject for Function4[
  P1,
  P2,
  P3,
  P4,
  R,
] with fn static_class_name() {
  Some(b"kotlin/jvm/functions/Function4")
}

///|
pub impl[P1, P2, P3, P4, R] Eq for Function4[P1, P2, P3, P4, R] with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl[P1, P2, P3, P4, R] Hash for Function4[P1, P2, P3, P4, R] with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[P1, P2, P3, P4, R] Show for Function4[P1, P2, P3, P4, R] with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Function4 with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Function4 with Eq::{equal, not_equal}

///|
pub extend Function4 with Hash::{hash_combine, hash}

///|
pub extend Function4 with Show::{output, to_string}

///|
pub impl[P1, P2, P3, P4, R] @debug.Debug for Function4[P1, P2, P3, P4, R] with fn to_repr(
  self,
) {
  @debug.Repr::opaque_("Function4", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Function4 with @debug.Debug::{to_repr}

///|
pub(open) trait IsFunction4 {
  fn as_function4(Self) -> Function4[
    @JniRuntime.JObject,
    @JniRuntime.JObject,
    @JniRuntime.JObject,
    @JniRuntime.JObject,
    @JniRuntime.JObject,
  ]
}

///|
pub impl[P1, P2, P3, P4, R] IsFunction4 for Function4[P1, P2, P3, P4, R] with fn as_function4(
  self,
) {
  Function4::from_jobject(self.0)
}

///|
pub extend Function4 with IsFunction4::{as_function4}
