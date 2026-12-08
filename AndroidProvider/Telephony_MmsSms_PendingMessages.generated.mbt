///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.MmsSms.PendingMessages>
/// java: android.provider.Telephony$MmsSms$PendingMessages
pub struct Telephony_MmsSms_PendingMessages(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Telephony_MmsSms_PendingMessages with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Telephony_MmsSms_PendingMessages with fn from_jobject(
  obj,
) {
  Telephony_MmsSms_PendingMessages(obj)
}

///|
pub impl @JniRuntime.JavaObject for Telephony_MmsSms_PendingMessages with fn static_class_name() {
  Some(b"android/provider/Telephony$MmsSms$PendingMessages")
}

///|
pub impl Eq for Telephony_MmsSms_PendingMessages with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Telephony_MmsSms_PendingMessages with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Telephony_MmsSms_PendingMessages with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Telephony_MmsSms_PendingMessages with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Telephony_MmsSms_PendingMessages with Eq::{equal, not_equal}

///|
pub extend Telephony_MmsSms_PendingMessages with Hash::{hash_combine, hash}

///|
pub extend Telephony_MmsSms_PendingMessages with Show::{output, to_string}

///|
pub impl @debug.Debug for Telephony_MmsSms_PendingMessages with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Telephony_MmsSms_PendingMessages",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Telephony_MmsSms_PendingMessages with @debug.Debug::{to_repr}

///|
pub(open) trait IsTelephony_MmsSms_PendingMessages {
  fn as_telephony_mms_sms_pending_messages(Self) -> Telephony_MmsSms_PendingMessages
}

///|
pub impl IsTelephony_MmsSms_PendingMessages for Telephony_MmsSms_PendingMessages with fn as_telephony_mms_sms_pending_messages(
  self,
) {
  self
}

///|
pub extend Telephony_MmsSms_PendingMessages with IsTelephony_MmsSms_PendingMessages::{
  as_telephony_mms_sms_pending_messages,
}

///|
pub impl IsBaseColumns for Telephony_MmsSms_PendingMessages with fn as_base_columns(
  self,
) {
  BaseColumns::from_jobject(self.0)
}

///|
pub extend Telephony_MmsSms_PendingMessages with IsBaseColumns::{
  as_base_columns,
}

///|
pub impl @JavaLang.IsObject for Telephony_MmsSms_PendingMessages with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Telephony_MmsSms_PendingMessages with @JavaLang.IsObject::{as_object}

///|
let f_telephony_mms_sms_pending_messages__content_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/Telephony$MmsSms$PendingMessages", b"CONTENT_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.MmsSms.PendingMessages#CONTENT_URI>
pub fn Telephony_MmsSms_PendingMessages::get_content_uri() -> @AndroidNet.Uri? {
  match f_telephony_mms_sms_pending_messages__content_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.MmsSms.PendingMessages#DUE_TIME>
pub const Telephony_MmsSms_PendingMessages_DUE_TIME : String = "due_time"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.MmsSms.PendingMessages#ERROR_CODE>
pub const Telephony_MmsSms_PendingMessages_ERROR_CODE : String = "err_code"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.MmsSms.PendingMessages#ERROR_TYPE>
pub const Telephony_MmsSms_PendingMessages_ERROR_TYPE : String = "err_type"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.MmsSms.PendingMessages#LAST_TRY>
pub const Telephony_MmsSms_PendingMessages_LAST_TRY : String = "last_try"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.MmsSms.PendingMessages#MSG_ID>
pub const Telephony_MmsSms_PendingMessages_MSG_ID : String = "msg_id"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.MmsSms.PendingMessages#MSG_TYPE>
pub const Telephony_MmsSms_PendingMessages_MSG_TYPE : String = "msg_type"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.MmsSms.PendingMessages#PROTO_TYPE>
pub const Telephony_MmsSms_PendingMessages_PROTO_TYPE : String = "proto_type"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.MmsSms.PendingMessages#RETRY_INDEX>
pub const Telephony_MmsSms_PendingMessages_RETRY_INDEX : String = "retry_index"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.MmsSms.PendingMessages#SUBSCRIPTION_ID>
pub const Telephony_MmsSms_PendingMessages_SUBSCRIPTION_ID : String = "pending_sub_id"

///|
pub fn[T : @JniRuntime.JavaObject] Telephony_MmsSms_PendingMessages::cast(
  obj : T,
) -> Telephony_MmsSms_PendingMessages? {
  @JniRuntime.cast(obj.as_jobject())
}
