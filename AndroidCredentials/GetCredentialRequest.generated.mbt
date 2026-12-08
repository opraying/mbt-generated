///|
/// java: android.credentials.GetCredentialRequest
/// shell: name only
pub struct GetCredentialRequest(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for GetCredentialRequest with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for GetCredentialRequest with fn from_jobject(
  obj,
) {
  GetCredentialRequest(obj)
}

///|
pub impl @JniRuntime.JavaObject for GetCredentialRequest with fn static_class_name() {
  Some(b"android/credentials/GetCredentialRequest")
}

///|
pub impl Eq for GetCredentialRequest with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for GetCredentialRequest with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for GetCredentialRequest with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend GetCredentialRequest with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend GetCredentialRequest with Eq::{equal, not_equal}

///|
pub extend GetCredentialRequest with Hash::{hash_combine, hash}

///|
pub extend GetCredentialRequest with Show::{output, to_string}

///|
pub impl @debug.Debug for GetCredentialRequest with fn to_repr(self) {
  @debug.Repr::opaque_(
    "GetCredentialRequest",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend GetCredentialRequest with @debug.Debug::{to_repr}

///|
pub(open) trait IsGetCredentialRequest {
  fn as_get_credential_request(Self) -> GetCredentialRequest
}

///|
pub impl IsGetCredentialRequest for GetCredentialRequest with fn as_get_credential_request(
  self,
) {
  self
}

///|
pub extend GetCredentialRequest with IsGetCredentialRequest::{
  as_get_credential_request,
}
