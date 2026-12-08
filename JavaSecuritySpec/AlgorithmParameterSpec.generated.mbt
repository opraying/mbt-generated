///|
/// java: java.security.spec.AlgorithmParameterSpec
/// shell: name only
pub struct AlgorithmParameterSpec(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AlgorithmParameterSpec with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AlgorithmParameterSpec with fn from_jobject(
  obj,
) {
  AlgorithmParameterSpec(obj)
}

///|
pub impl @JniRuntime.JavaObject for AlgorithmParameterSpec with fn static_class_name() {
  Some(b"java/security/spec/AlgorithmParameterSpec")
}

///|
pub impl Eq for AlgorithmParameterSpec with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AlgorithmParameterSpec with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AlgorithmParameterSpec with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AlgorithmParameterSpec with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AlgorithmParameterSpec with Eq::{equal, not_equal}

///|
pub extend AlgorithmParameterSpec with Hash::{hash_combine, hash}

///|
pub extend AlgorithmParameterSpec with Show::{output, to_string}

///|
pub impl @debug.Debug for AlgorithmParameterSpec with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AlgorithmParameterSpec",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AlgorithmParameterSpec with @debug.Debug::{to_repr}

///|
pub(open) trait IsAlgorithmParameterSpec {
  fn as_algorithm_parameter_spec(Self) -> AlgorithmParameterSpec
}

///|
pub impl IsAlgorithmParameterSpec for AlgorithmParameterSpec with fn as_algorithm_parameter_spec(
  self,
) {
  self
}

///|
pub extend AlgorithmParameterSpec with IsAlgorithmParameterSpec::{
  as_algorithm_parameter_spec,
}
