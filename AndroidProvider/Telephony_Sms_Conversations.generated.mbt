///|
/// Contains a view of SMS conversations (also referred to as threads).
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Sms.Conversations>
/// java: android.provider.Telephony$Sms$Conversations
pub struct Telephony_Sms_Conversations(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Telephony_Sms_Conversations with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Telephony_Sms_Conversations with fn from_jobject(
  obj,
) {
  Telephony_Sms_Conversations(obj)
}

///|
pub impl @JniRuntime.JavaObject for Telephony_Sms_Conversations with fn static_class_name() {
  Some(b"android/provider/Telephony$Sms$Conversations")
}

///|
pub impl Eq for Telephony_Sms_Conversations with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Telephony_Sms_Conversations with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Telephony_Sms_Conversations with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Telephony_Sms_Conversations with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Telephony_Sms_Conversations with Eq::{equal, not_equal}

///|
pub extend Telephony_Sms_Conversations with Hash::{hash_combine, hash}

///|
pub extend Telephony_Sms_Conversations with Show::{output, to_string}

///|
pub impl @debug.Debug for Telephony_Sms_Conversations with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Telephony_Sms_Conversations",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Telephony_Sms_Conversations with @debug.Debug::{to_repr}

///|
pub(open) trait IsTelephony_Sms_Conversations {
  fn as_telephony_sms_conversations(Self) -> Telephony_Sms_Conversations
}

///|
pub impl IsTelephony_Sms_Conversations for Telephony_Sms_Conversations with fn as_telephony_sms_conversations(
  self,
) {
  self
}

///|
pub extend Telephony_Sms_Conversations with IsTelephony_Sms_Conversations::{
  as_telephony_sms_conversations,
}

///|
pub impl IsBaseColumns for Telephony_Sms_Conversations with fn as_base_columns(
  self,
) {
  BaseColumns::from_jobject(self.0)
}

///|
pub extend Telephony_Sms_Conversations with IsBaseColumns::{as_base_columns}

///|
pub impl IsTelephony_TextBasedSmsColumns for Telephony_Sms_Conversations with fn as_telephony_text_based_sms_columns(
  self,
) {
  Telephony_TextBasedSmsColumns::from_jobject(self.0)
}

///|
pub extend Telephony_Sms_Conversations with IsTelephony_TextBasedSmsColumns::{
  as_telephony_text_based_sms_columns,
}

///|
pub impl @JavaLang.IsObject for Telephony_Sms_Conversations with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Telephony_Sms_Conversations with @JavaLang.IsObject::{as_object}

///|
let f_telephony_sms_conversations__content_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/Telephony$Sms$Conversations", b"CONTENT_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Sms.Conversations#CONTENT_URI>
pub fn Telephony_Sms_Conversations::get_content_uri() -> @AndroidNet.Uri? {
  match f_telephony_sms_conversations__content_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Sms.Conversations#DEFAULT_SORT_ORDER>
pub const Telephony_Sms_Conversations_DEFAULT_SORT_ORDER : String = "date DESC"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Sms.Conversations#MESSAGE_COUNT>
pub const Telephony_Sms_Conversations_MESSAGE_COUNT : String = "msg_count"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Sms.Conversations#SNIPPET>
pub const Telephony_Sms_Conversations_SNIPPET : String = "snippet"

///|
pub fn[T : @JniRuntime.JavaObject] Telephony_Sms_Conversations::cast(
  obj : T,
) -> Telephony_Sms_Conversations? {
  @JniRuntime.cast(obj.as_jobject())
}
