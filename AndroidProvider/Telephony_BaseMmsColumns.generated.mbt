///|
/// Base columns for tables that contain MMSs.
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.BaseMmsColumns>
/// java: android.provider.Telephony$BaseMmsColumns
pub struct Telephony_BaseMmsColumns(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Telephony_BaseMmsColumns with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Telephony_BaseMmsColumns with fn from_jobject(
  obj,
) {
  Telephony_BaseMmsColumns(obj)
}

///|
pub impl @JniRuntime.JavaObject for Telephony_BaseMmsColumns with fn static_class_name() {
  Some(b"android/provider/Telephony$BaseMmsColumns")
}

///|
pub impl Eq for Telephony_BaseMmsColumns with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Telephony_BaseMmsColumns with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Telephony_BaseMmsColumns with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Telephony_BaseMmsColumns with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Telephony_BaseMmsColumns with Eq::{equal, not_equal}

///|
pub extend Telephony_BaseMmsColumns with Hash::{hash_combine, hash}

///|
pub extend Telephony_BaseMmsColumns with Show::{output, to_string}

///|
pub impl @debug.Debug for Telephony_BaseMmsColumns with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Telephony_BaseMmsColumns",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Telephony_BaseMmsColumns with @debug.Debug::{to_repr}

///|
pub(open) trait IsTelephony_BaseMmsColumns {
  fn as_telephony_base_mms_columns(Self) -> Telephony_BaseMmsColumns
}

///|
pub impl IsTelephony_BaseMmsColumns for Telephony_BaseMmsColumns with fn as_telephony_base_mms_columns(
  self,
) {
  self
}

///|
pub extend Telephony_BaseMmsColumns with IsTelephony_BaseMmsColumns::{
  as_telephony_base_mms_columns,
}

///|
pub impl IsBaseColumns for Telephony_BaseMmsColumns with fn as_base_columns(
  self,
) {
  BaseColumns::from_jobject(self.0)
}

///|
pub extend Telephony_BaseMmsColumns with IsBaseColumns::{as_base_columns}

///|
pub impl @JavaLang.IsObject for Telephony_BaseMmsColumns with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Telephony_BaseMmsColumns with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.BaseMmsColumns#CONTENT_CLASS>
pub const Telephony_BaseMmsColumns_CONTENT_CLASS : String = "ct_cls"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.BaseMmsColumns#CONTENT_LOCATION>
pub const Telephony_BaseMmsColumns_CONTENT_LOCATION : String = "ct_l"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.BaseMmsColumns#CONTENT_TYPE>
pub const Telephony_BaseMmsColumns_CONTENT_TYPE : String = "ct_t"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.BaseMmsColumns#CREATOR>
pub const Telephony_BaseMmsColumns_CREATOR : String = "creator"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.BaseMmsColumns#DATE>
pub const Telephony_BaseMmsColumns_DATE : String = "date"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.BaseMmsColumns#DATE_SENT>
pub const Telephony_BaseMmsColumns_DATE_SENT : String = "date_sent"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.BaseMmsColumns#DELIVERY_REPORT>
pub const Telephony_BaseMmsColumns_DELIVERY_REPORT : String = "d_rpt"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.BaseMmsColumns#DELIVERY_TIME>
pub const Telephony_BaseMmsColumns_DELIVERY_TIME : String = "d_tm"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.BaseMmsColumns#EXPIRY>
pub const Telephony_BaseMmsColumns_EXPIRY : String = "exp"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.BaseMmsColumns#LOCKED>
pub const Telephony_BaseMmsColumns_LOCKED : String = "locked"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.BaseMmsColumns#MESSAGE_BOX>
pub const Telephony_BaseMmsColumns_MESSAGE_BOX : String = "msg_box"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.BaseMmsColumns#MESSAGE_BOX_ALL>
pub const Telephony_BaseMmsColumns_MESSAGE_BOX_ALL : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.BaseMmsColumns#MESSAGE_BOX_DRAFTS>
pub const Telephony_BaseMmsColumns_MESSAGE_BOX_DRAFTS : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.BaseMmsColumns#MESSAGE_BOX_FAILED>
pub const Telephony_BaseMmsColumns_MESSAGE_BOX_FAILED : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.BaseMmsColumns#MESSAGE_BOX_INBOX>
pub const Telephony_BaseMmsColumns_MESSAGE_BOX_INBOX : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.BaseMmsColumns#MESSAGE_BOX_OUTBOX>
pub const Telephony_BaseMmsColumns_MESSAGE_BOX_OUTBOX : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.BaseMmsColumns#MESSAGE_BOX_SENT>
pub const Telephony_BaseMmsColumns_MESSAGE_BOX_SENT : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.BaseMmsColumns#MESSAGE_CLASS>
pub const Telephony_BaseMmsColumns_MESSAGE_CLASS : String = "m_cls"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.BaseMmsColumns#MESSAGE_ID>
pub const Telephony_BaseMmsColumns_MESSAGE_ID : String = "m_id"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.BaseMmsColumns#MESSAGE_SIZE>
pub const Telephony_BaseMmsColumns_MESSAGE_SIZE : String = "m_size"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.BaseMmsColumns#MESSAGE_TYPE>
pub const Telephony_BaseMmsColumns_MESSAGE_TYPE : String = "m_type"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.BaseMmsColumns#MMS_VERSION>
pub const Telephony_BaseMmsColumns_MMS_VERSION : String = "v"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.BaseMmsColumns#PRIORITY>
pub const Telephony_BaseMmsColumns_PRIORITY : String = "pri"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.BaseMmsColumns#READ>
pub const Telephony_BaseMmsColumns_READ : String = "read"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.BaseMmsColumns#READ_REPORT>
pub const Telephony_BaseMmsColumns_READ_REPORT : String = "rr"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.BaseMmsColumns#READ_STATUS>
pub const Telephony_BaseMmsColumns_READ_STATUS : String = "read_status"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.BaseMmsColumns#REPORT_ALLOWED>
pub const Telephony_BaseMmsColumns_REPORT_ALLOWED : String = "rpt_a"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.BaseMmsColumns#RESPONSE_STATUS>
pub const Telephony_BaseMmsColumns_RESPONSE_STATUS : String = "resp_st"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.BaseMmsColumns#RESPONSE_TEXT>
pub const Telephony_BaseMmsColumns_RESPONSE_TEXT : String = "resp_txt"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.BaseMmsColumns#RETRIEVE_STATUS>
pub const Telephony_BaseMmsColumns_RETRIEVE_STATUS : String = "retr_st"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.BaseMmsColumns#RETRIEVE_TEXT>
pub const Telephony_BaseMmsColumns_RETRIEVE_TEXT : String = "retr_txt"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.BaseMmsColumns#RETRIEVE_TEXT_CHARSET>
pub const Telephony_BaseMmsColumns_RETRIEVE_TEXT_CHARSET : String = "retr_txt_cs"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.BaseMmsColumns#SEEN>
pub const Telephony_BaseMmsColumns_SEEN : String = "seen"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.BaseMmsColumns#STATUS>
pub const Telephony_BaseMmsColumns_STATUS : String = "st"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.BaseMmsColumns#SUBJECT>
pub const Telephony_BaseMmsColumns_SUBJECT : String = "sub"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.BaseMmsColumns#SUBJECT_CHARSET>
pub const Telephony_BaseMmsColumns_SUBJECT_CHARSET : String = "sub_cs"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.BaseMmsColumns#SUBSCRIPTION_ID>
pub const Telephony_BaseMmsColumns_SUBSCRIPTION_ID : String = "sub_id"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.BaseMmsColumns#TEXT_ONLY>
pub const Telephony_BaseMmsColumns_TEXT_ONLY : String = "text_only"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.BaseMmsColumns#THREAD_ID>
pub const Telephony_BaseMmsColumns_THREAD_ID : String = "thread_id"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.BaseMmsColumns#TRANSACTION_ID>
pub const Telephony_BaseMmsColumns_TRANSACTION_ID : String = "tr_id"

///|
pub fn[T : @JniRuntime.JavaObject] Telephony_BaseMmsColumns::cast(
  obj : T,
) -> Telephony_BaseMmsColumns? {
  @JniRuntime.cast(obj.as_jobject())
}
