///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Mms.Part>
/// java: android.provider.Telephony$Mms$Part
pub struct Telephony_Mms_Part(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Telephony_Mms_Part with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Telephony_Mms_Part with fn from_jobject(obj) {
  Telephony_Mms_Part(obj)
}

///|
pub impl @JniRuntime.JavaObject for Telephony_Mms_Part with fn static_class_name() {
  Some(b"android/provider/Telephony$Mms$Part")
}

///|
pub impl Eq for Telephony_Mms_Part with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Telephony_Mms_Part with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Telephony_Mms_Part with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Telephony_Mms_Part with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Telephony_Mms_Part with Eq::{equal, not_equal}

///|
pub extend Telephony_Mms_Part with Hash::{hash_combine, hash}

///|
pub extend Telephony_Mms_Part with Show::{output, to_string}

///|
pub impl @debug.Debug for Telephony_Mms_Part with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Telephony_Mms_Part",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Telephony_Mms_Part with @debug.Debug::{to_repr}

///|
pub(open) trait IsTelephony_Mms_Part {
  fn as_telephony_mms_part(Self) -> Telephony_Mms_Part
}

///|
pub impl IsTelephony_Mms_Part for Telephony_Mms_Part with fn as_telephony_mms_part(
  self,
) {
  self
}

///|
pub extend Telephony_Mms_Part with IsTelephony_Mms_Part::{as_telephony_mms_part}

///|
pub impl IsBaseColumns for Telephony_Mms_Part with fn as_base_columns(self) {
  BaseColumns::from_jobject(self.0)
}

///|
pub extend Telephony_Mms_Part with IsBaseColumns::{as_base_columns}

///|
pub impl @JavaLang.IsObject for Telephony_Mms_Part with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Telephony_Mms_Part with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Mms.Part#CHARSET>
pub const Telephony_Mms_Part_CHARSET : String = "chset"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Mms.Part#CONTENT_DISPOSITION>
pub const Telephony_Mms_Part_CONTENT_DISPOSITION : String = "cd"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Mms.Part#CONTENT_ID>
pub const Telephony_Mms_Part_CONTENT_ID : String = "cid"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Mms.Part#CONTENT_LOCATION>
pub const Telephony_Mms_Part_CONTENT_LOCATION : String = "cl"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Mms.Part#CONTENT_TYPE>
pub const Telephony_Mms_Part_CONTENT_TYPE : String = "ct"

///|
let f_telephony_mms_part__content_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/Telephony$Mms$Part", b"CONTENT_URI", b"Landroid/net/Uri;", true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Mms.Part#CONTENT_URI>
pub fn Telephony_Mms_Part::get_content_uri() -> @AndroidNet.Uri raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match f_telephony_mms_part__content_uri.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidNet.Uri::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidNet.Uri::from_jobject(obj)
  }
}

///|
pub fn Telephony_Mms_Part::content_uri_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Mms.Part#CT_START>
pub const Telephony_Mms_Part_CT_START : String = "ctt_s"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Mms.Part#CT_TYPE>
pub const Telephony_Mms_Part_CT_TYPE : String = "ctt_t"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Mms.Part#FILENAME>
pub const Telephony_Mms_Part_FILENAME : String = "fn"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Mms.Part#MSG_ID>
pub const Telephony_Mms_Part_MSG_ID : String = "mid"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Mms.Part#NAME>
pub const Telephony_Mms_Part_NAME : String = "name"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Mms.Part#SEQ>
pub const Telephony_Mms_Part_SEQ : String = "seq"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Mms.Part#TEXT>
pub const Telephony_Mms_Part_TEXT : String = "text"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Mms.Part#_DATA>
pub const Telephony_Mms_Part__DATA : String = "_data"

///|
let m_telephony_mms_part__get_part_uri_for_message : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/Telephony$Mms$Part", b"getPartUriForMessage", b"(Ljava/lang/String;)Landroid/net/Uri;",
  true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Mms.Part#getPartUriForMessage(java.lang.String)>
pub fn Telephony_Mms_Part::get_part_uri_for_message(
  message_id : String,
) -> @AndroidNet.Uri raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_telephony_mms_part__get_part_uri_for_message.borrow_args(1)
  args.set_string(0, message_id)
  let value = m_telephony_mms_part__get_part_uri_for_message.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_telephony_mms_part__get_part_uri_for_message.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidNet.Uri::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidNet.Uri::from_jobject(obj)
  }
}

///|
pub fn Telephony_Mms_Part::get_part_uri_for_message_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] Telephony_Mms_Part::cast(
  obj : T,
) -> Telephony_Mms_Part? {
  @JniRuntime.cast(obj.as_jobject())
}
