///|
/// Contains all draft text-based SMS messages in the SMS app.
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Sms.Draft>
/// java: android.provider.Telephony$Sms$Draft
pub struct Telephony_Sms_Draft(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Telephony_Sms_Draft with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Telephony_Sms_Draft with fn from_jobject(
  obj,
) {
  Telephony_Sms_Draft(obj)
}

///|
pub impl @JniRuntime.JavaObject for Telephony_Sms_Draft with fn static_class_name() {
  Some(b"android/provider/Telephony$Sms$Draft")
}

///|
pub impl Eq for Telephony_Sms_Draft with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Telephony_Sms_Draft with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Telephony_Sms_Draft with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Telephony_Sms_Draft with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Telephony_Sms_Draft with Eq::{equal, not_equal}

///|
pub extend Telephony_Sms_Draft with Hash::{hash_combine, hash}

///|
pub extend Telephony_Sms_Draft with Show::{output, to_string}

///|
pub impl @debug.Debug for Telephony_Sms_Draft with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Telephony_Sms_Draft",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Telephony_Sms_Draft with @debug.Debug::{to_repr}

///|
pub(open) trait IsTelephony_Sms_Draft {
  fn as_telephony_sms_draft(Self) -> Telephony_Sms_Draft
}

///|
pub impl IsTelephony_Sms_Draft for Telephony_Sms_Draft with fn as_telephony_sms_draft(
  self,
) {
  self
}

///|
pub extend Telephony_Sms_Draft with IsTelephony_Sms_Draft::{
  as_telephony_sms_draft,
}

///|
pub impl IsBaseColumns for Telephony_Sms_Draft with fn as_base_columns(self) {
  BaseColumns::from_jobject(self.0)
}

///|
pub extend Telephony_Sms_Draft with IsBaseColumns::{as_base_columns}

///|
pub impl IsTelephony_TextBasedSmsColumns for Telephony_Sms_Draft with fn as_telephony_text_based_sms_columns(
  self,
) {
  Telephony_TextBasedSmsColumns::from_jobject(self.0)
}

///|
pub extend Telephony_Sms_Draft with IsTelephony_TextBasedSmsColumns::{
  as_telephony_text_based_sms_columns,
}

///|
pub impl @JavaLang.IsObject for Telephony_Sms_Draft with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Telephony_Sms_Draft with @JavaLang.IsObject::{as_object}

///|
let f_telephony_sms_draft__content_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/Telephony$Sms$Draft", b"CONTENT_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Sms.Draft#CONTENT_URI>
pub fn Telephony_Sms_Draft::get_content_uri() -> @AndroidNet.Uri? {
  match f_telephony_sms_draft__content_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Sms.Draft#DEFAULT_SORT_ORDER>
pub const Telephony_Sms_Draft_DEFAULT_SORT_ORDER : String = "date DESC"

///|
pub fn[T : @JniRuntime.JavaObject] Telephony_Sms_Draft::cast(
  obj : T,
) -> Telephony_Sms_Draft? {
  @JniRuntime.cast(obj.as_jobject())
}
