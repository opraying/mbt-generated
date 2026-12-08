///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/security/SecureRandomParameters>
/// java: java.security.SecureRandomParameters
pub struct SecureRandomParameters(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SecureRandomParameters with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SecureRandomParameters with fn from_jobject(
  obj,
) {
  SecureRandomParameters(obj)
}

///|
pub impl @JniRuntime.JavaObject for SecureRandomParameters with fn static_class_name() {
  Some(b"java/security/SecureRandomParameters")
}

///|
pub impl Eq for SecureRandomParameters with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SecureRandomParameters with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SecureRandomParameters with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SecureRandomParameters with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SecureRandomParameters with Eq::{equal, not_equal}

///|
pub extend SecureRandomParameters with Hash::{hash_combine, hash}

///|
pub extend SecureRandomParameters with Show::{output, to_string}

///|
pub impl @debug.Debug for SecureRandomParameters with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SecureRandomParameters",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SecureRandomParameters with @debug.Debug::{to_repr}

///|
pub(open) trait IsSecureRandomParameters {
  fn as_secure_random_parameters(Self) -> SecureRandomParameters
}

///|
pub impl IsSecureRandomParameters for SecureRandomParameters with fn as_secure_random_parameters(
  self,
) {
  self
}

///|
pub extend SecureRandomParameters with IsSecureRandomParameters::{
  as_secure_random_parameters,
}

///|
pub fn SecureRandomParameters::as_object(
  self : SecureRandomParameters,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn[T : @JniRuntime.JavaObject] SecureRandomParameters::cast(
  obj : T,
) -> SecureRandomParameters? {
  @JniRuntime.cast(obj.as_jobject())
}
