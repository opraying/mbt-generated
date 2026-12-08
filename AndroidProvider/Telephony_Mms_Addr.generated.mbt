///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Mms.Addr>
/// java: android.provider.Telephony$Mms$Addr
pub struct Telephony_Mms_Addr(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Telephony_Mms_Addr with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Telephony_Mms_Addr with fn from_jobject(obj) {
  Telephony_Mms_Addr(obj)
}

///|
pub impl @JniRuntime.JavaObject for Telephony_Mms_Addr with fn static_class_name() {
  Some(b"android/provider/Telephony$Mms$Addr")
}

///|
pub impl Eq for Telephony_Mms_Addr with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Telephony_Mms_Addr with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Telephony_Mms_Addr with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Telephony_Mms_Addr with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Telephony_Mms_Addr with Eq::{equal, not_equal}

///|
pub extend Telephony_Mms_Addr with Hash::{hash_combine, hash}

///|
pub extend Telephony_Mms_Addr with Show::{output, to_string}

///|
pub impl @debug.Debug for Telephony_Mms_Addr with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Telephony_Mms_Addr",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Telephony_Mms_Addr with @debug.Debug::{to_repr}

///|
pub(open) trait IsTelephony_Mms_Addr {
  fn as_telephony_mms_addr(Self) -> Telephony_Mms_Addr
}

///|
pub impl IsTelephony_Mms_Addr for Telephony_Mms_Addr with fn as_telephony_mms_addr(
  self,
) {
  self
}

///|
pub extend Telephony_Mms_Addr with IsTelephony_Mms_Addr::{as_telephony_mms_addr}

///|
pub impl IsBaseColumns for Telephony_Mms_Addr with fn as_base_columns(self) {
  BaseColumns::from_jobject(self.0)
}

///|
pub extend Telephony_Mms_Addr with IsBaseColumns::{as_base_columns}

///|
pub impl @JavaLang.IsObject for Telephony_Mms_Addr with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Telephony_Mms_Addr with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Mms.Addr#ADDRESS>
pub const Telephony_Mms_Addr_ADDRESS : String = "address"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Mms.Addr#CHARSET>
pub const Telephony_Mms_Addr_CHARSET : String = "charset"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Mms.Addr#CONTACT_ID>
pub const Telephony_Mms_Addr_CONTACT_ID : String = "contact_id"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Mms.Addr#MSG_ID>
pub const Telephony_Mms_Addr_MSG_ID : String = "msg_id"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Mms.Addr#TYPE>
pub const Telephony_Mms_Addr_TYPE : String = "type"

///|
let m_telephony_mms_addr__get_addr_uri_for_message : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/Telephony$Mms$Addr", b"getAddrUriForMessage", b"(Ljava/lang/String;)Landroid/net/Uri;",
  true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Mms.Addr#getAddrUriForMessage(java.lang.String)>
pub fn Telephony_Mms_Addr::get_addr_uri_for_message(
  message_id : String,
) -> @AndroidNet.Uri raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_telephony_mms_addr__get_addr_uri_for_message.borrow_args(1)
  args.set_string(0, message_id)
  let value = m_telephony_mms_addr__get_addr_uri_for_message.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_telephony_mms_addr__get_addr_uri_for_message.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidNet.Uri::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidNet.Uri::from_jobject(obj)
  }
}

///|
pub fn Telephony_Mms_Addr::get_addr_uri_for_message_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] Telephony_Mms_Addr::cast(
  obj : T,
) -> Telephony_Mms_Addr? {
  @JniRuntime.cast(obj.as_jobject())
}
