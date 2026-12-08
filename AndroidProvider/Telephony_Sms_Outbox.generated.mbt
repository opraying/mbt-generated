///|
/// Contains all pending outgoing text-based SMS messages.
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Sms.Outbox>
/// java: android.provider.Telephony$Sms$Outbox
pub struct Telephony_Sms_Outbox(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Telephony_Sms_Outbox with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Telephony_Sms_Outbox with fn from_jobject(
  obj,
) {
  Telephony_Sms_Outbox(obj)
}

///|
pub impl @JniRuntime.JavaObject for Telephony_Sms_Outbox with fn static_class_name() {
  Some(b"android/provider/Telephony$Sms$Outbox")
}

///|
pub impl Eq for Telephony_Sms_Outbox with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Telephony_Sms_Outbox with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Telephony_Sms_Outbox with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Telephony_Sms_Outbox with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Telephony_Sms_Outbox with Eq::{equal, not_equal}

///|
pub extend Telephony_Sms_Outbox with Hash::{hash_combine, hash}

///|
pub extend Telephony_Sms_Outbox with Show::{output, to_string}

///|
pub impl @debug.Debug for Telephony_Sms_Outbox with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Telephony_Sms_Outbox",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Telephony_Sms_Outbox with @debug.Debug::{to_repr}

///|
pub(open) trait IsTelephony_Sms_Outbox {
  fn as_telephony_sms_outbox(Self) -> Telephony_Sms_Outbox
}

///|
pub impl IsTelephony_Sms_Outbox for Telephony_Sms_Outbox with fn as_telephony_sms_outbox(
  self,
) {
  self
}

///|
pub extend Telephony_Sms_Outbox with IsTelephony_Sms_Outbox::{
  as_telephony_sms_outbox,
}

///|
pub impl IsBaseColumns for Telephony_Sms_Outbox with fn as_base_columns(self) {
  BaseColumns::from_jobject(self.0)
}

///|
pub extend Telephony_Sms_Outbox with IsBaseColumns::{as_base_columns}

///|
pub impl IsTelephony_TextBasedSmsColumns for Telephony_Sms_Outbox with fn as_telephony_text_based_sms_columns(
  self,
) {
  Telephony_TextBasedSmsColumns::from_jobject(self.0)
}

///|
pub extend Telephony_Sms_Outbox with IsTelephony_TextBasedSmsColumns::{
  as_telephony_text_based_sms_columns,
}

///|
pub impl @JavaLang.IsObject for Telephony_Sms_Outbox with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Telephony_Sms_Outbox with @JavaLang.IsObject::{as_object}

///|
let f_telephony_sms_outbox__content_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/Telephony$Sms$Outbox", b"CONTENT_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Sms.Outbox#CONTENT_URI>
pub fn Telephony_Sms_Outbox::get_content_uri() -> @AndroidNet.Uri? {
  match f_telephony_sms_outbox__content_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Sms.Outbox#DEFAULT_SORT_ORDER>
pub const Telephony_Sms_Outbox_DEFAULT_SORT_ORDER : String = "date DESC"

///|
pub fn[T : @JniRuntime.JavaObject] Telephony_Sms_Outbox::cast(
  obj : T,
) -> Telephony_Sms_Outbox? {
  @JniRuntime.cast(obj.as_jobject())
}
