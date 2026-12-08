///|
/// Contains all MMS messages.
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Mms>
/// java: android.provider.Telephony$Mms
pub struct Telephony_Mms(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Telephony_Mms with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Telephony_Mms with fn from_jobject(obj) {
  Telephony_Mms(obj)
}

///|
pub impl @JniRuntime.JavaObject for Telephony_Mms with fn static_class_name() {
  Some(b"android/provider/Telephony$Mms")
}

///|
pub impl Eq for Telephony_Mms with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Telephony_Mms with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Telephony_Mms with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Telephony_Mms with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Telephony_Mms with Eq::{equal, not_equal}

///|
pub extend Telephony_Mms with Hash::{hash_combine, hash}

///|
pub extend Telephony_Mms with Show::{output, to_string}

///|
pub impl @debug.Debug for Telephony_Mms with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Telephony_Mms",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Telephony_Mms with @debug.Debug::{to_repr}

///|
pub(open) trait IsTelephony_Mms {
  fn as_telephony_mms(Self) -> Telephony_Mms
}

///|
pub impl IsTelephony_Mms for Telephony_Mms with fn as_telephony_mms(self) {
  self
}

///|
pub extend Telephony_Mms with IsTelephony_Mms::{as_telephony_mms}

///|
pub impl IsBaseColumns for Telephony_Mms with fn as_base_columns(self) {
  BaseColumns::from_jobject(self.0)
}

///|
pub extend Telephony_Mms with IsBaseColumns::{as_base_columns}

///|
pub impl IsTelephony_BaseMmsColumns for Telephony_Mms with fn as_telephony_base_mms_columns(
  self,
) {
  Telephony_BaseMmsColumns::from_jobject(self.0)
}

///|
pub extend Telephony_Mms with IsTelephony_BaseMmsColumns::{
  as_telephony_base_mms_columns,
}

///|
pub impl @JavaLang.IsObject for Telephony_Mms with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Telephony_Mms with @JavaLang.IsObject::{as_object}

///|
let f_telephony_mms__content_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/Telephony$Mms", b"CONTENT_URI", b"Landroid/net/Uri;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Mms#CONTENT_URI>
pub fn Telephony_Mms::get_content_uri() -> @AndroidNet.Uri? {
  match f_telephony_mms__content_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Mms#DEFAULT_SORT_ORDER>
pub const Telephony_Mms_DEFAULT_SORT_ORDER : String = "date DESC"

///|
let f_telephony_mms__report_request_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/Telephony$Mms", b"REPORT_REQUEST_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Mms#REPORT_REQUEST_URI>
pub fn Telephony_Mms::get_report_request_uri() -> @AndroidNet.Uri? {
  match f_telephony_mms__report_request_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let f_telephony_mms__report_status_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/Telephony$Mms", b"REPORT_STATUS_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Mms#REPORT_STATUS_URI>
pub fn Telephony_Mms::get_report_status_uri() -> @AndroidNet.Uri? {
  match f_telephony_mms__report_status_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Telephony_Mms::cast(
  obj : T,
) -> Telephony_Mms? {
  @JniRuntime.cast(obj.as_jobject())
}
