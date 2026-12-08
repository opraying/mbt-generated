///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Mms.Rate>
/// java: android.provider.Telephony$Mms$Rate
pub struct Telephony_Mms_Rate(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Telephony_Mms_Rate with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Telephony_Mms_Rate with fn from_jobject(obj) {
  Telephony_Mms_Rate(obj)
}

///|
pub impl @JniRuntime.JavaObject for Telephony_Mms_Rate with fn static_class_name() {
  Some(b"android/provider/Telephony$Mms$Rate")
}

///|
pub impl Eq for Telephony_Mms_Rate with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Telephony_Mms_Rate with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Telephony_Mms_Rate with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Telephony_Mms_Rate with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Telephony_Mms_Rate with Eq::{equal, not_equal}

///|
pub extend Telephony_Mms_Rate with Hash::{hash_combine, hash}

///|
pub extend Telephony_Mms_Rate with Show::{output, to_string}

///|
pub impl @debug.Debug for Telephony_Mms_Rate with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Telephony_Mms_Rate",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Telephony_Mms_Rate with @debug.Debug::{to_repr}

///|
pub(open) trait IsTelephony_Mms_Rate {
  fn as_telephony_mms_rate(Self) -> Telephony_Mms_Rate
}

///|
pub impl IsTelephony_Mms_Rate for Telephony_Mms_Rate with fn as_telephony_mms_rate(
  self,
) {
  self
}

///|
pub extend Telephony_Mms_Rate with IsTelephony_Mms_Rate::{as_telephony_mms_rate}

///|
pub impl @JavaLang.IsObject for Telephony_Mms_Rate with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Telephony_Mms_Rate with @JavaLang.IsObject::{as_object}

///|
let f_telephony_mms_rate__content_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/Telephony$Mms$Rate", b"CONTENT_URI", b"Landroid/net/Uri;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Mms.Rate#CONTENT_URI>
pub fn Telephony_Mms_Rate::get_content_uri() -> @AndroidNet.Uri? {
  match f_telephony_mms_rate__content_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Mms.Rate#SENT_TIME>
pub const Telephony_Mms_Rate_SENT_TIME : String = "sent_time"

///|
pub fn[T : @JniRuntime.JavaObject] Telephony_Mms_Rate::cast(
  obj : T,
) -> Telephony_Mms_Rate? {
  @JniRuntime.cast(obj.as_jobject())
}
