///|
/// Docs: <https://developer.android.com/reference/androidx/activity/PipHintTrackerKt>
/// java: androidx.activity.PipHintTrackerKt
pub struct PipHintTrackerKt(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PipHintTrackerKt with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PipHintTrackerKt with fn from_jobject(obj) {
  PipHintTrackerKt(obj)
}

///|
pub impl @JniRuntime.JavaObject for PipHintTrackerKt with fn static_class_name() {
  Some(b"androidx/activity/PipHintTrackerKt")
}

///|
pub impl Eq for PipHintTrackerKt with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PipHintTrackerKt with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PipHintTrackerKt with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PipHintTrackerKt with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PipHintTrackerKt with Eq::{equal, not_equal}

///|
pub extend PipHintTrackerKt with Hash::{hash_combine, hash}

///|
pub extend PipHintTrackerKt with Show::{output, to_string}

///|
pub impl @debug.Debug for PipHintTrackerKt with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PipHintTrackerKt",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PipHintTrackerKt with @debug.Debug::{to_repr}

///|
pub(open) trait IsPipHintTrackerKt {
  fn as_pip_hint_tracker_kt(Self) -> PipHintTrackerKt
}

///|
pub impl IsPipHintTrackerKt for PipHintTrackerKt with fn as_pip_hint_tracker_kt(
  self,
) {
  self
}

///|
pub extend PipHintTrackerKt with IsPipHintTrackerKt::{as_pip_hint_tracker_kt}

///|
pub impl @JavaLang.IsObject for PipHintTrackerKt with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PipHintTrackerKt with @JavaLang.IsObject::{as_object}

///|
pub fn[T : @JniRuntime.JavaObject] PipHintTrackerKt::cast(
  obj : T,
) -> PipHintTrackerKt? {
  @JniRuntime.cast(obj.as_jobject())
}
