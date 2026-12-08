///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Mms.Draft>
/// java: android.provider.Telephony$Mms$Draft
pub struct Telephony_Mms_Draft(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Telephony_Mms_Draft with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Telephony_Mms_Draft with fn from_jobject(
  obj,
) {
  Telephony_Mms_Draft(obj)
}

///|
pub impl @JniRuntime.JavaObject for Telephony_Mms_Draft with fn static_class_name() {
  Some(b"android/provider/Telephony$Mms$Draft")
}

///|
pub impl Eq for Telephony_Mms_Draft with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Telephony_Mms_Draft with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Telephony_Mms_Draft with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Telephony_Mms_Draft with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Telephony_Mms_Draft with Eq::{equal, not_equal}

///|
pub extend Telephony_Mms_Draft with Hash::{hash_combine, hash}

///|
pub extend Telephony_Mms_Draft with Show::{output, to_string}

///|
pub impl @debug.Debug for Telephony_Mms_Draft with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Telephony_Mms_Draft",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Telephony_Mms_Draft with @debug.Debug::{to_repr}

///|
pub(open) trait IsTelephony_Mms_Draft {
  fn as_telephony_mms_draft(Self) -> Telephony_Mms_Draft
}

///|
pub impl IsTelephony_Mms_Draft for Telephony_Mms_Draft with fn as_telephony_mms_draft(
  self,
) {
  self
}

///|
pub extend Telephony_Mms_Draft with IsTelephony_Mms_Draft::{
  as_telephony_mms_draft,
}

///|
pub impl IsBaseColumns for Telephony_Mms_Draft with fn as_base_columns(self) {
  BaseColumns::from_jobject(self.0)
}

///|
pub extend Telephony_Mms_Draft with IsBaseColumns::{as_base_columns}

///|
pub impl IsTelephony_BaseMmsColumns for Telephony_Mms_Draft with fn as_telephony_base_mms_columns(
  self,
) {
  Telephony_BaseMmsColumns::from_jobject(self.0)
}

///|
pub extend Telephony_Mms_Draft with IsTelephony_BaseMmsColumns::{
  as_telephony_base_mms_columns,
}

///|
pub impl @JavaLang.IsObject for Telephony_Mms_Draft with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Telephony_Mms_Draft with @JavaLang.IsObject::{as_object}

///|
let f_telephony_mms_draft__content_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/Telephony$Mms$Draft", b"CONTENT_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Mms.Draft#CONTENT_URI>
pub fn Telephony_Mms_Draft::get_content_uri() -> @AndroidNet.Uri? {
  match f_telephony_mms_draft__content_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Mms.Draft#DEFAULT_SORT_ORDER>
pub const Telephony_Mms_Draft_DEFAULT_SORT_ORDER : String = "date DESC"

///|
pub fn[T : @JniRuntime.JavaObject] Telephony_Mms_Draft::cast(
  obj : T,
) -> Telephony_Mms_Draft? {
  @JniRuntime.cast(obj.as_jobject())
}
