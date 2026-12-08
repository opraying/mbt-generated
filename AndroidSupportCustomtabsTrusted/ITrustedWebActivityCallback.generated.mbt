///|
/// java: android.support.customtabs.trusted.ITrustedWebActivityCallback
/// shell: name only
pub struct ITrustedWebActivityCallback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ITrustedWebActivityCallback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ITrustedWebActivityCallback with fn from_jobject(
  obj,
) {
  ITrustedWebActivityCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for ITrustedWebActivityCallback with fn static_class_name() {
  Some(b"android/support/customtabs/trusted/ITrustedWebActivityCallback")
}

///|
pub impl Eq for ITrustedWebActivityCallback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ITrustedWebActivityCallback with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ITrustedWebActivityCallback with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ITrustedWebActivityCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ITrustedWebActivityCallback with Eq::{equal, not_equal}

///|
pub extend ITrustedWebActivityCallback with Hash::{hash_combine, hash}

///|
pub extend ITrustedWebActivityCallback with Show::{output, to_string}

///|
pub impl @debug.Debug for ITrustedWebActivityCallback with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ITrustedWebActivityCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ITrustedWebActivityCallback with @debug.Debug::{to_repr}

///|
pub(open) trait IsITrustedWebActivityCallback {
  fn as_i_trusted_web_activity_callback(Self) -> ITrustedWebActivityCallback
}

///|
pub impl IsITrustedWebActivityCallback for ITrustedWebActivityCallback with fn as_i_trusted_web_activity_callback(
  self,
) {
  self
}

///|
pub extend ITrustedWebActivityCallback with IsITrustedWebActivityCallback::{
  as_i_trusted_web_activity_callback,
}
