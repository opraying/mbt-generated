///|
/// java: android.support.customtabs.IEngagementSignalsCallback$Stub
/// shell: name only
pub struct IEngagementSignalsCallback_Stub(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for IEngagementSignalsCallback_Stub with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for IEngagementSignalsCallback_Stub with fn from_jobject(
  obj,
) {
  IEngagementSignalsCallback_Stub(obj)
}

///|
pub impl @JniRuntime.JavaObject for IEngagementSignalsCallback_Stub with fn static_class_name() {
  Some(b"android/support/customtabs/IEngagementSignalsCallback$Stub")
}

///|
pub impl Eq for IEngagementSignalsCallback_Stub with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for IEngagementSignalsCallback_Stub with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for IEngagementSignalsCallback_Stub with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend IEngagementSignalsCallback_Stub with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend IEngagementSignalsCallback_Stub with Eq::{equal, not_equal}

///|
pub extend IEngagementSignalsCallback_Stub with Hash::{hash_combine, hash}

///|
pub extend IEngagementSignalsCallback_Stub with Show::{output, to_string}

///|
pub impl @debug.Debug for IEngagementSignalsCallback_Stub with fn to_repr(self) {
  @debug.Repr::opaque_(
    "IEngagementSignalsCallback_Stub",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend IEngagementSignalsCallback_Stub with @debug.Debug::{to_repr}

///|
pub(open) trait IsIEngagementSignalsCallback_Stub {
  fn as_i_engagement_signals_callback_stub(Self) -> IEngagementSignalsCallback_Stub
}

///|
pub impl IsIEngagementSignalsCallback_Stub for IEngagementSignalsCallback_Stub with fn as_i_engagement_signals_callback_stub(
  self,
) {
  self
}

///|
pub extend IEngagementSignalsCallback_Stub with IsIEngagementSignalsCallback_Stub::{
  as_i_engagement_signals_callback_stub,
}

///|
pub impl IsIEngagementSignalsCallback for IEngagementSignalsCallback_Stub with fn as_i_engagement_signals_callback(
  self,
) {
  IEngagementSignalsCallback::from_jobject(self.0)
}

///|
pub extend IEngagementSignalsCallback_Stub with IsIEngagementSignalsCallback::{
  as_i_engagement_signals_callback,
}
