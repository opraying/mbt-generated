///|
/// Contains constants for SMS related Intents that are broadcast.
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Sms.Intents>
/// java: android.provider.Telephony$Sms$Intents
pub struct Telephony_Sms_Intents(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Telephony_Sms_Intents with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Telephony_Sms_Intents with fn from_jobject(
  obj,
) {
  Telephony_Sms_Intents(obj)
}

///|
pub impl @JniRuntime.JavaObject for Telephony_Sms_Intents with fn static_class_name() {
  Some(b"android/provider/Telephony$Sms$Intents")
}

///|
pub impl Eq for Telephony_Sms_Intents with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Telephony_Sms_Intents with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Telephony_Sms_Intents with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Telephony_Sms_Intents with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Telephony_Sms_Intents with Eq::{equal, not_equal}

///|
pub extend Telephony_Sms_Intents with Hash::{hash_combine, hash}

///|
pub extend Telephony_Sms_Intents with Show::{output, to_string}

///|
pub impl @debug.Debug for Telephony_Sms_Intents with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Telephony_Sms_Intents",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Telephony_Sms_Intents with @debug.Debug::{to_repr}

///|
pub(open) trait IsTelephony_Sms_Intents {
  fn as_telephony_sms_intents(Self) -> Telephony_Sms_Intents
}

///|
pub impl IsTelephony_Sms_Intents for Telephony_Sms_Intents with fn as_telephony_sms_intents(
  self,
) {
  self
}

///|
pub extend Telephony_Sms_Intents with IsTelephony_Sms_Intents::{
  as_telephony_sms_intents,
}

///|
pub impl @JavaLang.IsObject for Telephony_Sms_Intents with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Telephony_Sms_Intents with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Sms.Intents#ACTION_CHANGE_DEFAULT>
pub const Telephony_Sms_Intents_ACTION_CHANGE_DEFAULT : String = "android.provider.Telephony.ACTION_CHANGE_DEFAULT"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Sms.Intents#ACTION_DEFAULT_SMS_PACKAGE_CHANGED>
pub const Telephony_Sms_Intents_ACTION_DEFAULT_SMS_PACKAGE_CHANGED : String = "android.provider.action.DEFAULT_SMS_PACKAGE_CHANGED"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Sms.Intents#ACTION_EXTERNAL_PROVIDER_CHANGE>
pub const Telephony_Sms_Intents_ACTION_EXTERNAL_PROVIDER_CHANGE : String = "android.provider.action.EXTERNAL_PROVIDER_CHANGE"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Sms.Intents#DATA_SMS_RECEIVED_ACTION>
pub const Telephony_Sms_Intents_DATA_SMS_RECEIVED_ACTION : String = "android.intent.action.DATA_SMS_RECEIVED"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Sms.Intents#EXTRA_IS_DEFAULT_SMS_APP>
pub const Telephony_Sms_Intents_EXTRA_IS_DEFAULT_SMS_APP : String = "android.provider.extra.IS_DEFAULT_SMS_APP"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Sms.Intents#EXTRA_PACKAGE_NAME>
pub const Telephony_Sms_Intents_EXTRA_PACKAGE_NAME : String = "package"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Sms.Intents#RESULT_SMS_DATABASE_ERROR>
pub const Telephony_Sms_Intents_RESULT_SMS_DATABASE_ERROR : Int32 = 10

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Sms.Intents#RESULT_SMS_DISPATCH_FAILURE>
pub const Telephony_Sms_Intents_RESULT_SMS_DISPATCH_FAILURE : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Sms.Intents#RESULT_SMS_DUPLICATED>
pub const Telephony_Sms_Intents_RESULT_SMS_DUPLICATED : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Sms.Intents#RESULT_SMS_GENERIC_ERROR>
pub const Telephony_Sms_Intents_RESULT_SMS_GENERIC_ERROR : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Sms.Intents#RESULT_SMS_HANDLED>
pub const Telephony_Sms_Intents_RESULT_SMS_HANDLED : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Sms.Intents#RESULT_SMS_INVALID_URI>
pub const Telephony_Sms_Intents_RESULT_SMS_INVALID_URI : Int32 = 11

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Sms.Intents#RESULT_SMS_NULL_MESSAGE>
pub const Telephony_Sms_Intents_RESULT_SMS_NULL_MESSAGE : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Sms.Intents#RESULT_SMS_NULL_PDU>
pub const Telephony_Sms_Intents_RESULT_SMS_NULL_PDU : Int32 = 7

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Sms.Intents#RESULT_SMS_OUT_OF_MEMORY>
pub const Telephony_Sms_Intents_RESULT_SMS_OUT_OF_MEMORY : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Sms.Intents#RESULT_SMS_RECEIVED_WHILE_ENCRYPTED>
pub const Telephony_Sms_Intents_RESULT_SMS_RECEIVED_WHILE_ENCRYPTED : Int32 = 9

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Sms.Intents#RESULT_SMS_UNSUPPORTED>
pub const Telephony_Sms_Intents_RESULT_SMS_UNSUPPORTED : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Sms.Intents#SECRET_CODE_ACTION>
pub const Telephony_Sms_Intents_SECRET_CODE_ACTION : String = "android.provider.Telephony.SECRET_CODE"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Sms.Intents#SIM_FULL_ACTION>
pub const Telephony_Sms_Intents_SIM_FULL_ACTION : String = "android.provider.Telephony.SIM_FULL"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Sms.Intents#SMS_CB_RECEIVED_ACTION>
pub const Telephony_Sms_Intents_SMS_CB_RECEIVED_ACTION : String = "android.provider.Telephony.SMS_CB_RECEIVED"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Sms.Intents#SMS_DELIVER_ACTION>
pub const Telephony_Sms_Intents_SMS_DELIVER_ACTION : String = "android.provider.Telephony.SMS_DELIVER"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Sms.Intents#SMS_RECEIVED_ACTION>
pub const Telephony_Sms_Intents_SMS_RECEIVED_ACTION : String = "android.provider.Telephony.SMS_RECEIVED"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Sms.Intents#SMS_REJECTED_ACTION>
pub const Telephony_Sms_Intents_SMS_REJECTED_ACTION : String = "android.provider.Telephony.SMS_REJECTED"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Sms.Intents#SMS_SERVICE_CATEGORY_PROGRAM_DATA_RECEIVED_ACTION>
pub const Telephony_Sms_Intents_SMS_SERVICE_CATEGORY_PROGRAM_DATA_RECEIVED_ACTION : String = "android.provider.Telephony.SMS_SERVICE_CATEGORY_PROGRAM_DATA_RECEIVED"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Sms.Intents#WAP_PUSH_DELIVER_ACTION>
pub const Telephony_Sms_Intents_WAP_PUSH_DELIVER_ACTION : String = "android.provider.Telephony.WAP_PUSH_DELIVER"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Sms.Intents#WAP_PUSH_RECEIVED_ACTION>
pub const Telephony_Sms_Intents_WAP_PUSH_RECEIVED_ACTION : String = "android.provider.Telephony.WAP_PUSH_RECEIVED"

///|
let m_telephony_sms_intents__get_messages_from_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/Telephony$Sms$Intents", b"getMessagesFromIntent", b"(Landroid/content/Intent;)[Landroid/telephony/SmsMessage;",
  true,
)

///|
/// Read the PDUs out of an `#SMS_RECEIVED_ACTION` or a `#DATA_SMS_RECEIVED_ACTION` intent.
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Sms.Intents#getMessagesFromIntent(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] Telephony_Sms_Intents::get_messages_from_intent(
  intent : T,
) -> @JniRuntime.JObjectArray[@AndroidTelephony.SmsMessage]? {
  let value = m_telephony_sms_intents__get_messages_from_intent.invoke_static_obj_obj(
    intent.as_intent().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Telephony_Sms_Intents::cast(
  obj : T,
) -> Telephony_Sms_Intents? {
  @JniRuntime.cast(obj.as_jobject())
}
