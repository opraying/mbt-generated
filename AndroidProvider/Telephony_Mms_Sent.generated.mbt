///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Mms.Sent>
/// java: android.provider.Telephony$Mms$Sent
pub struct Telephony_Mms_Sent(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Telephony_Mms_Sent with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Telephony_Mms_Sent with fn from_jobject(obj) {
  Telephony_Mms_Sent(obj)
}

///|
pub impl @JniRuntime.JavaObject for Telephony_Mms_Sent with fn static_class_name() {
  Some(b"android/provider/Telephony$Mms$Sent")
}

///|
pub impl Eq for Telephony_Mms_Sent with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Telephony_Mms_Sent with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Telephony_Mms_Sent with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Telephony_Mms_Sent with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Telephony_Mms_Sent with Eq::{equal, not_equal}

///|
pub extend Telephony_Mms_Sent with Hash::{hash_combine, hash}

///|
pub extend Telephony_Mms_Sent with Show::{output, to_string}

///|
pub impl @debug.Debug for Telephony_Mms_Sent with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Telephony_Mms_Sent",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Telephony_Mms_Sent with @debug.Debug::{to_repr}

///|
pub(open) trait IsTelephony_Mms_Sent {
  fn as_telephony_mms_sent(Self) -> Telephony_Mms_Sent
}

///|
pub impl IsTelephony_Mms_Sent for Telephony_Mms_Sent with fn as_telephony_mms_sent(
  self,
) {
  self
}

///|
pub extend Telephony_Mms_Sent with IsTelephony_Mms_Sent::{as_telephony_mms_sent}

///|
pub impl IsBaseColumns for Telephony_Mms_Sent with fn as_base_columns(self) {
  BaseColumns::from_jobject(self.0)
}

///|
pub extend Telephony_Mms_Sent with IsBaseColumns::{as_base_columns}

///|
pub impl IsTelephony_BaseMmsColumns for Telephony_Mms_Sent with fn as_telephony_base_mms_columns(
  self,
) {
  Telephony_BaseMmsColumns::from_jobject(self.0)
}

///|
pub extend Telephony_Mms_Sent with IsTelephony_BaseMmsColumns::{
  as_telephony_base_mms_columns,
}

///|
pub impl @JavaLang.IsObject for Telephony_Mms_Sent with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Telephony_Mms_Sent with @JavaLang.IsObject::{as_object}

///|
let f_telephony_mms_sent__content_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/Telephony$Mms$Sent", b"CONTENT_URI", b"Landroid/net/Uri;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Mms.Sent#CONTENT_URI>
pub fn Telephony_Mms_Sent::get_content_uri() -> @AndroidNet.Uri? {
  match f_telephony_mms_sent__content_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Mms.Sent#DEFAULT_SORT_ORDER>
pub const Telephony_Mms_Sent_DEFAULT_SORT_ORDER : String = "date DESC"

///|
pub fn[T : @JniRuntime.JavaObject] Telephony_Mms_Sent::cast(
  obj : T,
) -> Telephony_Mms_Sent? {
  @JniRuntime.cast(obj.as_jobject())
}
