/// java: android.credentials.GetCredentialRequest
/// shell: name only
pub struct GetCredentialRequest(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for GetCredentialRequest with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for GetCredentialRequest with from_jobject(obj) {
  GetCredentialRequest(obj)
}

pub impl @JniRuntime.JavaObject for GetCredentialRequest with static_class_name() {
  Some(b"android/credentials/GetCredentialRequest")
}

pub impl Eq for GetCredentialRequest with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for GetCredentialRequest with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for GetCredentialRequest with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend GetCredentialRequest with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend GetCredentialRequest with Eq::{equal, not_equal}

pub extend GetCredentialRequest with Hash::{hash_combine, hash}

pub extend GetCredentialRequest with Show::{output, to_string}

pub impl @debug.Debug for GetCredentialRequest with to_repr(self) {
  @debug.Repr::opaque_("GetCredentialRequest", @debug.Repr::literal(self.0.to_string()))
}

pub extend GetCredentialRequest with @debug.Debug::{to_repr}

pub(open) trait IsGetCredentialRequest {
  as_get_credential_request(Self) -> GetCredentialRequest
}

pub impl IsGetCredentialRequest for GetCredentialRequest with as_get_credential_request(self) {
  self
}

pub extend GetCredentialRequest with IsGetCredentialRequest::{as_get_credential_request}

