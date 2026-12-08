///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Mms.Outbox>
/// java: android.provider.Telephony$Mms$Outbox
pub struct Telephony_Mms_Outbox(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Telephony_Mms_Outbox with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Telephony_Mms_Outbox with fn from_jobject(
  obj,
) {
  Telephony_Mms_Outbox(obj)
}

///|
pub impl @JniRuntime.JavaObject for Telephony_Mms_Outbox with fn static_class_name() {
  Some(b"android/provider/Telephony$Mms$Outbox")
}

///|
pub impl Eq for Telephony_Mms_Outbox with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Telephony_Mms_Outbox with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Telephony_Mms_Outbox with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Telephony_Mms_Outbox with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Telephony_Mms_Outbox with Eq::{equal, not_equal}

///|
pub extend Telephony_Mms_Outbox with Hash::{hash_combine, hash}

///|
pub extend Telephony_Mms_Outbox with Show::{output, to_string}

///|
pub impl @debug.Debug for Telephony_Mms_Outbox with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Telephony_Mms_Outbox",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Telephony_Mms_Outbox with @debug.Debug::{to_repr}

///|
pub(open) trait IsTelephony_Mms_Outbox {
  fn as_telephony_mms_outbox(Self) -> Telephony_Mms_Outbox
}

///|
pub impl IsTelephony_Mms_Outbox for Telephony_Mms_Outbox with fn as_telephony_mms_outbox(
  self,
) {
  self
}

///|
pub extend Telephony_Mms_Outbox with IsTelephony_Mms_Outbox::{
  as_telephony_mms_outbox,
}

///|
pub impl IsBaseColumns for Telephony_Mms_Outbox with fn as_base_columns(self) {
  BaseColumns::from_jobject(self.0)
}

///|
pub extend Telephony_Mms_Outbox with IsBaseColumns::{as_base_columns}

///|
pub impl IsTelephony_BaseMmsColumns for Telephony_Mms_Outbox with fn as_telephony_base_mms_columns(
  self,
) {
  Telephony_BaseMmsColumns::from_jobject(self.0)
}

///|
pub extend Telephony_Mms_Outbox with IsTelephony_BaseMmsColumns::{
  as_telephony_base_mms_columns,
}

///|
pub impl @JavaLang.IsObject for Telephony_Mms_Outbox with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Telephony_Mms_Outbox with @JavaLang.IsObject::{as_object}

///|
let f_telephony_mms_outbox__content_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/Telephony$Mms$Outbox", b"CONTENT_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Mms.Outbox#CONTENT_URI>
pub fn Telephony_Mms_Outbox::get_content_uri() -> @AndroidNet.Uri? {
  match f_telephony_mms_outbox__content_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Mms.Outbox#DEFAULT_SORT_ORDER>
pub const Telephony_Mms_Outbox_DEFAULT_SORT_ORDER : String = "date DESC"

///|
pub fn[T : @JniRuntime.JavaObject] Telephony_Mms_Outbox::cast(
  obj : T,
) -> Telephony_Mms_Outbox? {
  @JniRuntime.cast(obj.as_jobject())
}
