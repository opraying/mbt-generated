/// java: android.credentials.GetCredentialException
/// shell: name only
pub struct GetCredentialException(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for GetCredentialException with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for GetCredentialException with from_jobject(obj) {
  GetCredentialException(obj)
}

pub impl @JniRuntime.JavaObject for GetCredentialException with static_class_name() {
  Some(b"android/credentials/GetCredentialException")
}

pub impl Eq for GetCredentialException with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for GetCredentialException with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for GetCredentialException with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend GetCredentialException with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend GetCredentialException with Eq::{equal, not_equal}

pub extend GetCredentialException with Hash::{hash_combine, hash}

pub extend GetCredentialException with Show::{output, to_string}

pub impl @debug.Debug for GetCredentialException with to_repr(self) {
  @debug.Repr::opaque_("GetCredentialException", @debug.Repr::literal(self.0.to_string()))
}

pub extend GetCredentialException with @debug.Debug::{to_repr}

pub(open) trait IsGetCredentialException {
  as_get_credential_exception(Self) -> GetCredentialException
}

pub impl IsGetCredentialException for GetCredentialException with as_get_credential_exception(self) {
  self
}

pub extend GetCredentialException with IsGetCredentialException::{as_get_credential_exception}

