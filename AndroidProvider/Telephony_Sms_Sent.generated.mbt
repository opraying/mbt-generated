///|
/// Contains all sent text-based SMS messages in the SMS app.
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Sms.Sent>
/// java: android.provider.Telephony$Sms$Sent
pub struct Telephony_Sms_Sent(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Telephony_Sms_Sent with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Telephony_Sms_Sent with fn from_jobject(obj) {
  Telephony_Sms_Sent(obj)
}

///|
pub impl @JniRuntime.JavaObject for Telephony_Sms_Sent with fn static_class_name() {
  Some(b"android/provider/Telephony$Sms$Sent")
}

///|
pub impl Eq for Telephony_Sms_Sent with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Telephony_Sms_Sent with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Telephony_Sms_Sent with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Telephony_Sms_Sent with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Telephony_Sms_Sent with Eq::{equal, not_equal}

///|
pub extend Telephony_Sms_Sent with Hash::{hash_combine, hash}

///|
pub extend Telephony_Sms_Sent with Show::{output, to_string}

///|
pub impl @debug.Debug for Telephony_Sms_Sent with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Telephony_Sms_Sent",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Telephony_Sms_Sent with @debug.Debug::{to_repr}

///|
pub(open) trait IsTelephony_Sms_Sent {
  fn as_telephony_sms_sent(Self) -> Telephony_Sms_Sent
}

///|
pub impl IsTelephony_Sms_Sent for Telephony_Sms_Sent with fn as_telephony_sms_sent(
  self,
) {
  self
}

///|
pub extend Telephony_Sms_Sent with IsTelephony_Sms_Sent::{as_telephony_sms_sent}

///|
pub impl IsBaseColumns for Telephony_Sms_Sent with fn as_base_columns(self) {
  BaseColumns::from_jobject(self.0)
}

///|
pub extend Telephony_Sms_Sent with IsBaseColumns::{as_base_columns}

///|
pub impl IsTelephony_TextBasedSmsColumns for Telephony_Sms_Sent with fn as_telephony_text_based_sms_columns(
  self,
) {
  Telephony_TextBasedSmsColumns::from_jobject(self.0)
}

///|
pub extend Telephony_Sms_Sent with IsTelephony_TextBasedSmsColumns::{
  as_telephony_text_based_sms_columns,
}

///|
pub impl @JavaLang.IsObject for Telephony_Sms_Sent with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Telephony_Sms_Sent with @JavaLang.IsObject::{as_object}

///|
let f_telephony_sms_sent__content_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/Telephony$Sms$Sent", b"CONTENT_URI", b"Landroid/net/Uri;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Sms.Sent#CONTENT_URI>
pub fn Telephony_Sms_Sent::get_content_uri() -> @AndroidNet.Uri? {
  match f_telephony_sms_sent__content_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Sms.Sent#DEFAULT_SORT_ORDER>
pub const Telephony_Sms_Sent_DEFAULT_SORT_ORDER : String = "date DESC"

///|
pub fn[T : @JniRuntime.JavaObject] Telephony_Sms_Sent::cast(
  obj : T,
) -> Telephony_Sms_Sent? {
  @JniRuntime.cast(obj.as_jobject())
}
