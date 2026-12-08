///|
/// java: android.security.identity.IdentityCredential
/// shell: name only
pub struct IdentityCredential(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for IdentityCredential with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for IdentityCredential with fn from_jobject(obj) {
  IdentityCredential(obj)
}

///|
pub impl @JniRuntime.JavaObject for IdentityCredential with fn static_class_name() {
  Some(b"android/security/identity/IdentityCredential")
}

///|
pub impl Eq for IdentityCredential with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for IdentityCredential with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for IdentityCredential with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend IdentityCredential with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend IdentityCredential with Eq::{equal, not_equal}

///|
pub extend IdentityCredential with Hash::{hash_combine, hash}

///|
pub extend IdentityCredential with Show::{output, to_string}

///|
pub impl @debug.Debug for IdentityCredential with fn to_repr(self) {
  @debug.Repr::opaque_(
    "IdentityCredential",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend IdentityCredential with @debug.Debug::{to_repr}

///|
pub(open) trait IsIdentityCredential {
  fn as_identity_credential(Self) -> IdentityCredential
}

///|
pub impl IsIdentityCredential for IdentityCredential with fn as_identity_credential(
  self,
) {
  self
}

///|
pub extend IdentityCredential with IsIdentityCredential::{
  as_identity_credential,
}
