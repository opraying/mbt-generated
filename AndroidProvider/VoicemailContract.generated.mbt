///|
/// The contract between the voicemail provider and applications.
/// Docs: <https://developer.android.com/reference/android/provider/VoicemailContract>
/// java: android.provider.VoicemailContract
pub struct VoicemailContract(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for VoicemailContract with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for VoicemailContract with fn from_jobject(obj) {
  VoicemailContract(obj)
}

///|
pub impl @JniRuntime.JavaObject for VoicemailContract with fn static_class_name() {
  Some(b"android/provider/VoicemailContract")
}

///|
pub impl Eq for VoicemailContract with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for VoicemailContract with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for VoicemailContract with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend VoicemailContract with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend VoicemailContract with Eq::{equal, not_equal}

///|
pub extend VoicemailContract with Hash::{hash_combine, hash}

///|
pub extend VoicemailContract with Show::{output, to_string}

///|
pub impl @debug.Debug for VoicemailContract with fn to_repr(self) {
  @debug.Repr::opaque_(
    "VoicemailContract",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend VoicemailContract with @debug.Debug::{to_repr}

///|
pub(open) trait IsVoicemailContract {
  fn as_voicemail_contract(Self) -> VoicemailContract
}

///|
pub impl IsVoicemailContract for VoicemailContract with fn as_voicemail_contract(
  self,
) {
  self
}

///|
pub extend VoicemailContract with IsVoicemailContract::{as_voicemail_contract}

///|
pub impl @JavaLang.IsObject for VoicemailContract with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend VoicemailContract with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/VoicemailContract#ACTION_FETCH_VOICEMAIL>
pub const VoicemailContract_ACTION_FETCH_VOICEMAIL : String = "android.intent.action.FETCH_VOICEMAIL"

///|
/// Docs: <https://developer.android.com/reference/android/provider/VoicemailContract#ACTION_NEW_VOICEMAIL>
pub const VoicemailContract_ACTION_NEW_VOICEMAIL : String = "android.intent.action.NEW_VOICEMAIL"

///|
/// Docs: <https://developer.android.com/reference/android/provider/VoicemailContract#ACTION_SYNC_VOICEMAIL>
pub const VoicemailContract_ACTION_SYNC_VOICEMAIL : String = "android.provider.action.SYNC_VOICEMAIL"

///|
/// Docs: <https://developer.android.com/reference/android/provider/VoicemailContract#AUTHORITY>
pub const VoicemailContract_AUTHORITY : String = "com.android.voicemail"

///|
/// Docs: <https://developer.android.com/reference/android/provider/VoicemailContract#EXTRA_PHONE_ACCOUNT_HANDLE>
pub const VoicemailContract_EXTRA_PHONE_ACCOUNT_HANDLE : String = "android.provider.extra.PHONE_ACCOUNT_HANDLE"

///|
/// Docs: <https://developer.android.com/reference/android/provider/VoicemailContract#EXTRA_SELF_CHANGE>
pub const VoicemailContract_EXTRA_SELF_CHANGE : String = "com.android.voicemail.extra.SELF_CHANGE"

///|
/// Docs: <https://developer.android.com/reference/android/provider/VoicemailContract#PARAM_KEY_SOURCE_PACKAGE>
pub const VoicemailContract_PARAM_KEY_SOURCE_PACKAGE : String = "source_package"

///|
pub fn[T : @JniRuntime.JavaObject] VoicemailContract::cast(
  obj : T,
) -> VoicemailContract? {
  @JniRuntime.cast(obj.as_jobject())
}
