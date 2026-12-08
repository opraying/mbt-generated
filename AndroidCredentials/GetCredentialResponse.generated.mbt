///|
/// java: android.credentials.GetCredentialResponse
/// shell: name only
pub struct GetCredentialResponse(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for GetCredentialResponse with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for GetCredentialResponse with fn from_jobject(
  obj,
) {
  GetCredentialResponse(obj)
}

///|
pub impl @JniRuntime.JavaObject for GetCredentialResponse with fn static_class_name() {
  Some(b"android/credentials/GetCredentialResponse")
}

///|
pub impl Eq for GetCredentialResponse with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for GetCredentialResponse with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for GetCredentialResponse with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend GetCredentialResponse with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend GetCredentialResponse with Eq::{equal, not_equal}

///|
pub extend GetCredentialResponse with Hash::{hash_combine, hash}

///|
pub extend GetCredentialResponse with Show::{output, to_string}

///|
pub impl @debug.Debug for GetCredentialResponse with fn to_repr(self) {
  @debug.Repr::opaque_(
    "GetCredentialResponse",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend GetCredentialResponse with @debug.Debug::{to_repr}

///|
pub(open) trait IsGetCredentialResponse {
  fn as_get_credential_response(Self) -> GetCredentialResponse
}

///|
pub impl IsGetCredentialResponse for GetCredentialResponse with fn as_get_credential_response(
  self,
) {
  self
}

///|
pub extend GetCredentialResponse with IsGetCredentialResponse::{
  as_get_credential_response,
}
