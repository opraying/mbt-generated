///|
/// java: android.support.customtabs.IEngagementSignalsCallback
/// shell: name only
pub struct IEngagementSignalsCallback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for IEngagementSignalsCallback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for IEngagementSignalsCallback with fn from_jobject(
  obj,
) {
  IEngagementSignalsCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for IEngagementSignalsCallback with fn static_class_name() {
  Some(b"android/support/customtabs/IEngagementSignalsCallback")
}

///|
pub impl Eq for IEngagementSignalsCallback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for IEngagementSignalsCallback with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for IEngagementSignalsCallback with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend IEngagementSignalsCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend IEngagementSignalsCallback with Eq::{equal, not_equal}

///|
pub extend IEngagementSignalsCallback with Hash::{hash_combine, hash}

///|
pub extend IEngagementSignalsCallback with Show::{output, to_string}

///|
pub impl @debug.Debug for IEngagementSignalsCallback with fn to_repr(self) {
  @debug.Repr::opaque_(
    "IEngagementSignalsCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend IEngagementSignalsCallback with @debug.Debug::{to_repr}

///|
pub(open) trait IsIEngagementSignalsCallback {
  fn as_i_engagement_signals_callback(Self) -> IEngagementSignalsCallback
}

///|
pub impl IsIEngagementSignalsCallback for IEngagementSignalsCallback with fn as_i_engagement_signals_callback(
  self,
) {
  self
}

///|
pub extend IEngagementSignalsCallback with IsIEngagementSignalsCallback::{
  as_i_engagement_signals_callback,
}
