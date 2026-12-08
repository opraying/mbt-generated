///|
/// java: android.support.customtabs.trusted.ITrustedWebActivityService$Stub
/// shell: name only
pub struct ITrustedWebActivityService_Stub(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ITrustedWebActivityService_Stub with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ITrustedWebActivityService_Stub with fn from_jobject(
  obj,
) {
  ITrustedWebActivityService_Stub(obj)
}

///|
pub impl @JniRuntime.JavaObject for ITrustedWebActivityService_Stub with fn static_class_name() {
  Some(b"android/support/customtabs/trusted/ITrustedWebActivityService$Stub")
}

///|
pub impl Eq for ITrustedWebActivityService_Stub with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ITrustedWebActivityService_Stub with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ITrustedWebActivityService_Stub with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ITrustedWebActivityService_Stub with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ITrustedWebActivityService_Stub with Eq::{equal, not_equal}

///|
pub extend ITrustedWebActivityService_Stub with Hash::{hash_combine, hash}

///|
pub extend ITrustedWebActivityService_Stub with Show::{output, to_string}

///|
pub impl @debug.Debug for ITrustedWebActivityService_Stub with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ITrustedWebActivityService_Stub",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ITrustedWebActivityService_Stub with @debug.Debug::{to_repr}

///|
pub(open) trait IsITrustedWebActivityService_Stub {
  fn as_i_trusted_web_activity_service_stub(Self) -> ITrustedWebActivityService_Stub
}

///|
pub impl IsITrustedWebActivityService_Stub for ITrustedWebActivityService_Stub with fn as_i_trusted_web_activity_service_stub(
  self,
) {
  self
}

///|
pub extend ITrustedWebActivityService_Stub with IsITrustedWebActivityService_Stub::{
  as_i_trusted_web_activity_service_stub,
}

///|
pub impl IsITrustedWebActivityService for ITrustedWebActivityService_Stub with fn as_i_trusted_web_activity_service(
  self,
) {
  ITrustedWebActivityService::from_jobject(self.0)
}

///|
pub extend ITrustedWebActivityService_Stub with IsITrustedWebActivityService::{
  as_i_trusted_web_activity_service,
}
