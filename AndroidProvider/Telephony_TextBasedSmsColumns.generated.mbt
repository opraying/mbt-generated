///|
/// Base columns for tables that contain text-based SMSs.
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.TextBasedSmsColumns>
/// java: android.provider.Telephony$TextBasedSmsColumns
pub struct Telephony_TextBasedSmsColumns(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Telephony_TextBasedSmsColumns with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Telephony_TextBasedSmsColumns with fn from_jobject(
  obj,
) {
  Telephony_TextBasedSmsColumns(obj)
}

///|
pub impl @JniRuntime.JavaObject for Telephony_TextBasedSmsColumns with fn static_class_name() {
  Some(b"android/provider/Telephony$TextBasedSmsColumns")
}

///|
pub impl Eq for Telephony_TextBasedSmsColumns with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Telephony_TextBasedSmsColumns with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Telephony_TextBasedSmsColumns with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Telephony_TextBasedSmsColumns with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Telephony_TextBasedSmsColumns with Eq::{equal, not_equal}

///|
pub extend Telephony_TextBasedSmsColumns with Hash::{hash_combine, hash}

///|
pub extend Telephony_TextBasedSmsColumns with Show::{output, to_string}

///|
pub impl @debug.Debug for Telephony_TextBasedSmsColumns with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Telephony_TextBasedSmsColumns",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Telephony_TextBasedSmsColumns with @debug.Debug::{to_repr}

///|
pub(open) trait IsTelephony_TextBasedSmsColumns {
  fn as_telephony_text_based_sms_columns(Self) -> Telephony_TextBasedSmsColumns
}

///|
pub impl IsTelephony_TextBasedSmsColumns for Telephony_TextBasedSmsColumns with fn as_telephony_text_based_sms_columns(
  self,
) {
  self
}

///|
pub extend Telephony_TextBasedSmsColumns with IsTelephony_TextBasedSmsColumns::{
  as_telephony_text_based_sms_columns,
}

///|
pub impl @JavaLang.IsObject for Telephony_TextBasedSmsColumns with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Telephony_TextBasedSmsColumns with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.TextBasedSmsColumns#ADDRESS>
pub const Telephony_TextBasedSmsColumns_ADDRESS : String = "address"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.TextBasedSmsColumns#BODY>
pub const Telephony_TextBasedSmsColumns_BODY : String = "body"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.TextBasedSmsColumns#CREATOR>
pub const Telephony_TextBasedSmsColumns_CREATOR : String = "creator"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.TextBasedSmsColumns#DATE>
pub const Telephony_TextBasedSmsColumns_DATE : String = "date"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.TextBasedSmsColumns#DATE_SENT>
pub const Telephony_TextBasedSmsColumns_DATE_SENT : String = "date_sent"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.TextBasedSmsColumns#ERROR_CODE>
pub const Telephony_TextBasedSmsColumns_ERROR_CODE : String = "error_code"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.TextBasedSmsColumns#LOCKED>
pub const Telephony_TextBasedSmsColumns_LOCKED : String = "locked"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.TextBasedSmsColumns#MESSAGE_TYPE_ALL>
pub const Telephony_TextBasedSmsColumns_MESSAGE_TYPE_ALL : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.TextBasedSmsColumns#MESSAGE_TYPE_DRAFT>
pub const Telephony_TextBasedSmsColumns_MESSAGE_TYPE_DRAFT : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.TextBasedSmsColumns#MESSAGE_TYPE_FAILED>
pub const Telephony_TextBasedSmsColumns_MESSAGE_TYPE_FAILED : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.TextBasedSmsColumns#MESSAGE_TYPE_INBOX>
pub const Telephony_TextBasedSmsColumns_MESSAGE_TYPE_INBOX : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.TextBasedSmsColumns#MESSAGE_TYPE_OUTBOX>
pub const Telephony_TextBasedSmsColumns_MESSAGE_TYPE_OUTBOX : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.TextBasedSmsColumns#MESSAGE_TYPE_QUEUED>
pub const Telephony_TextBasedSmsColumns_MESSAGE_TYPE_QUEUED : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.TextBasedSmsColumns#MESSAGE_TYPE_SENT>
pub const Telephony_TextBasedSmsColumns_MESSAGE_TYPE_SENT : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.TextBasedSmsColumns#PERSON>
pub const Telephony_TextBasedSmsColumns_PERSON : String = "person"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.TextBasedSmsColumns#PROTOCOL>
pub const Telephony_TextBasedSmsColumns_PROTOCOL : String = "protocol"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.TextBasedSmsColumns#READ>
pub const Telephony_TextBasedSmsColumns_READ : String = "read"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.TextBasedSmsColumns#REPLY_PATH_PRESENT>
pub const Telephony_TextBasedSmsColumns_REPLY_PATH_PRESENT : String = "reply_path_present"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.TextBasedSmsColumns#SEEN>
pub const Telephony_TextBasedSmsColumns_SEEN : String = "seen"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.TextBasedSmsColumns#SERVICE_CENTER>
pub const Telephony_TextBasedSmsColumns_SERVICE_CENTER : String = "service_center"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.TextBasedSmsColumns#STATUS>
pub const Telephony_TextBasedSmsColumns_STATUS : String = "status"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.TextBasedSmsColumns#STATUS_COMPLETE>
pub const Telephony_TextBasedSmsColumns_STATUS_COMPLETE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.TextBasedSmsColumns#STATUS_FAILED>
pub const Telephony_TextBasedSmsColumns_STATUS_FAILED : Int32 = 64

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.TextBasedSmsColumns#STATUS_NONE>
pub const Telephony_TextBasedSmsColumns_STATUS_NONE : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.TextBasedSmsColumns#STATUS_PENDING>
pub const Telephony_TextBasedSmsColumns_STATUS_PENDING : Int32 = 32

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.TextBasedSmsColumns#SUBJECT>
pub const Telephony_TextBasedSmsColumns_SUBJECT : String = "subject"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.TextBasedSmsColumns#SUBSCRIPTION_ID>
pub const Telephony_TextBasedSmsColumns_SUBSCRIPTION_ID : String = "sub_id"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.TextBasedSmsColumns#THREAD_ID>
pub const Telephony_TextBasedSmsColumns_THREAD_ID : String = "thread_id"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.TextBasedSmsColumns#TYPE>
pub const Telephony_TextBasedSmsColumns_TYPE : String = "type"

///|
pub fn[T : @JniRuntime.JavaObject] Telephony_TextBasedSmsColumns::cast(
  obj : T,
) -> Telephony_TextBasedSmsColumns? {
  @JniRuntime.cast(obj.as_jobject())
}
