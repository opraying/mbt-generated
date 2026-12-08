///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/IntentSenderRequest.Companion>
/// java: androidx.activity.result.IntentSenderRequest$Companion
pub struct IntentSenderRequest_Companion(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for IntentSenderRequest_Companion with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for IntentSenderRequest_Companion with fn from_jobject(
  obj,
) {
  IntentSenderRequest_Companion(obj)
}

///|
pub impl @JniRuntime.JavaObject for IntentSenderRequest_Companion with fn static_class_name() {
  Some(b"androidx/activity/result/IntentSenderRequest$Companion")
}

///|
pub impl Eq for IntentSenderRequest_Companion with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for IntentSenderRequest_Companion with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for IntentSenderRequest_Companion with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend IntentSenderRequest_Companion with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend IntentSenderRequest_Companion with Eq::{equal, not_equal}

///|
pub extend IntentSenderRequest_Companion with Hash::{hash_combine, hash}

///|
pub extend IntentSenderRequest_Companion with Show::{output, to_string}

///|
pub impl @debug.Debug for IntentSenderRequest_Companion with fn to_repr(self) {
  @debug.Repr::opaque_(
    "IntentSenderRequest_Companion",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend IntentSenderRequest_Companion with @debug.Debug::{to_repr}

///|
pub(open) trait IsIntentSenderRequest_Companion {
  fn as_intent_sender_request_companion(Self) -> IntentSenderRequest_Companion
}

///|
pub impl IsIntentSenderRequest_Companion for IntentSenderRequest_Companion with fn as_intent_sender_request_companion(
  self,
) {
  self
}

///|
pub extend IntentSenderRequest_Companion with IsIntentSenderRequest_Companion::{
  as_intent_sender_request_companion,
}

///|
pub impl @JavaLang.IsObject for IntentSenderRequest_Companion with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend IntentSenderRequest_Companion with @JavaLang.IsObject::{as_object}

///|
pub fn[T : @JniRuntime.JavaObject] IntentSenderRequest_Companion::cast(
  obj : T,
) -> IntentSenderRequest_Companion? {
  @JniRuntime.cast(obj.as_jobject())
}
