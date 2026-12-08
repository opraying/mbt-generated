///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Mms.Intents>
/// java: android.provider.Telephony$Mms$Intents
pub struct Telephony_Mms_Intents(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Telephony_Mms_Intents with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Telephony_Mms_Intents with fn from_jobject(
  obj,
) {
  Telephony_Mms_Intents(obj)
}

///|
pub impl @JniRuntime.JavaObject for Telephony_Mms_Intents with fn static_class_name() {
  Some(b"android/provider/Telephony$Mms$Intents")
}

///|
pub impl Eq for Telephony_Mms_Intents with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Telephony_Mms_Intents with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Telephony_Mms_Intents with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Telephony_Mms_Intents with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Telephony_Mms_Intents with Eq::{equal, not_equal}

///|
pub extend Telephony_Mms_Intents with Hash::{hash_combine, hash}

///|
pub extend Telephony_Mms_Intents with Show::{output, to_string}

///|
pub impl @debug.Debug for Telephony_Mms_Intents with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Telephony_Mms_Intents",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Telephony_Mms_Intents with @debug.Debug::{to_repr}

///|
pub(open) trait IsTelephony_Mms_Intents {
  fn as_telephony_mms_intents(Self) -> Telephony_Mms_Intents
}

///|
pub impl IsTelephony_Mms_Intents for Telephony_Mms_Intents with fn as_telephony_mms_intents(
  self,
) {
  self
}

///|
pub extend Telephony_Mms_Intents with IsTelephony_Mms_Intents::{
  as_telephony_mms_intents,
}

///|
pub impl @JavaLang.IsObject for Telephony_Mms_Intents with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Telephony_Mms_Intents with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Mms.Intents#CONTENT_CHANGED_ACTION>
pub const Telephony_Mms_Intents_CONTENT_CHANGED_ACTION : String = "android.intent.action.CONTENT_CHANGED"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Mms.Intents#DELETED_CONTENTS>
pub const Telephony_Mms_Intents_DELETED_CONTENTS : String = "deleted_contents"

///|
pub fn[T : @JniRuntime.JavaObject] Telephony_Mms_Intents::cast(
  obj : T,
) -> Telephony_Mms_Intents? {
  @JniRuntime.cast(obj.as_jobject())
}
