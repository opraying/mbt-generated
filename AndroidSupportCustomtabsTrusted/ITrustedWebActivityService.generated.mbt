///|
/// java: android.support.customtabs.trusted.ITrustedWebActivityService
/// shell: name only
pub struct ITrustedWebActivityService(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ITrustedWebActivityService with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ITrustedWebActivityService with fn from_jobject(
  obj,
) {
  ITrustedWebActivityService(obj)
}

///|
pub impl @JniRuntime.JavaObject for ITrustedWebActivityService with fn static_class_name() {
  Some(b"android/support/customtabs/trusted/ITrustedWebActivityService")
}

///|
pub impl Eq for ITrustedWebActivityService with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ITrustedWebActivityService with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ITrustedWebActivityService with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ITrustedWebActivityService with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ITrustedWebActivityService with Eq::{equal, not_equal}

///|
pub extend ITrustedWebActivityService with Hash::{hash_combine, hash}

///|
pub extend ITrustedWebActivityService with Show::{output, to_string}

///|
pub impl @debug.Debug for ITrustedWebActivityService with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ITrustedWebActivityService",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ITrustedWebActivityService with @debug.Debug::{to_repr}

///|
pub(open) trait IsITrustedWebActivityService {
  fn as_i_trusted_web_activity_service(Self) -> ITrustedWebActivityService
}

///|
pub impl IsITrustedWebActivityService for ITrustedWebActivityService with fn as_i_trusted_web_activity_service(
  self,
) {
  self
}

///|
pub extend ITrustedWebActivityService with IsITrustedWebActivityService::{
  as_i_trusted_web_activity_service,
}
