///|
/// Docs: <https://developer.android.com/reference/java/security/Policy.Parameters>
/// java: java.security.Policy$Parameters
pub struct Policy_Parameters(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Policy_Parameters with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Policy_Parameters with fn from_jobject(obj) {
  Policy_Parameters(obj)
}

///|
pub impl @JniRuntime.JavaObject for Policy_Parameters with fn static_class_name() {
  Some(b"java/security/Policy$Parameters")
}

///|
pub impl Eq for Policy_Parameters with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Policy_Parameters with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Policy_Parameters with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Policy_Parameters with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Policy_Parameters with Eq::{equal, not_equal}

///|
pub extend Policy_Parameters with Hash::{hash_combine, hash}

///|
pub extend Policy_Parameters with Show::{output, to_string}

///|
pub impl @debug.Debug for Policy_Parameters with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Policy_Parameters",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Policy_Parameters with @debug.Debug::{to_repr}

///|
pub(open) trait IsPolicy_Parameters {
  fn as_policy_parameters(Self) -> Policy_Parameters
}

///|
pub impl IsPolicy_Parameters for Policy_Parameters with fn as_policy_parameters(
  self,
) {
  self
}

///|
pub extend Policy_Parameters with IsPolicy_Parameters::{as_policy_parameters}

///|
pub fn Policy_Parameters::as_object(
  self : Policy_Parameters,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn[T : @JniRuntime.JavaObject] Policy_Parameters::cast(
  obj : T,
) -> Policy_Parameters? {
  @JniRuntime.cast(obj.as_jobject())
}
