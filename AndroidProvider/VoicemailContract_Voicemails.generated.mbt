///|
/// Defines fields exposed through the /voicemail path of this content provider.
/// Docs: <https://developer.android.com/reference/android/provider/VoicemailContract.Voicemails>
/// java: android.provider.VoicemailContract$Voicemails
pub struct VoicemailContract_Voicemails(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for VoicemailContract_Voicemails with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for VoicemailContract_Voicemails with fn from_jobject(
  obj,
) {
  VoicemailContract_Voicemails(obj)
}

///|
pub impl @JniRuntime.JavaObject for VoicemailContract_Voicemails with fn static_class_name() {
  Some(b"android/provider/VoicemailContract$Voicemails")
}

///|
pub impl Eq for VoicemailContract_Voicemails with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for VoicemailContract_Voicemails with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for VoicemailContract_Voicemails with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend VoicemailContract_Voicemails with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend VoicemailContract_Voicemails with Eq::{equal, not_equal}

///|
pub extend VoicemailContract_Voicemails with Hash::{hash_combine, hash}

///|
pub extend VoicemailContract_Voicemails with Show::{output, to_string}

///|
pub impl @debug.Debug for VoicemailContract_Voicemails with fn to_repr(self) {
  @debug.Repr::opaque_(
    "VoicemailContract_Voicemails",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend VoicemailContract_Voicemails with @debug.Debug::{to_repr}

///|
pub(open) trait IsVoicemailContract_Voicemails {
  fn as_voicemail_contract_voicemails(Self) -> VoicemailContract_Voicemails
}

///|
pub impl IsVoicemailContract_Voicemails for VoicemailContract_Voicemails with fn as_voicemail_contract_voicemails(
  self,
) {
  self
}

///|
pub extend VoicemailContract_Voicemails with IsVoicemailContract_Voicemails::{
  as_voicemail_contract_voicemails,
}

///|
pub impl IsBaseColumns for VoicemailContract_Voicemails with fn as_base_columns(
  self,
) {
  BaseColumns::from_jobject(self.0)
}

///|
pub extend VoicemailContract_Voicemails with IsBaseColumns::{as_base_columns}

///|
pub impl IsOpenableColumns for VoicemailContract_Voicemails with fn as_openable_columns(
  self,
) {
  OpenableColumns::from_jobject(self.0)
}

///|
pub extend VoicemailContract_Voicemails with IsOpenableColumns::{
  as_openable_columns,
}

///|
pub impl @JavaLang.IsObject for VoicemailContract_Voicemails with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend VoicemailContract_Voicemails with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/VoicemailContract.Voicemails#ARCHIVED>
pub const VoicemailContract_Voicemails_ARCHIVED : String = "archived"

///|
/// Docs: <https://developer.android.com/reference/android/provider/VoicemailContract.Voicemails#BACKED_UP>
pub const VoicemailContract_Voicemails_BACKED_UP : String = "backed_up"

///|
let f_voicemail_contract_voicemails__content_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/VoicemailContract$Voicemails", b"CONTENT_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/VoicemailContract.Voicemails#CONTENT_URI>
pub fn VoicemailContract_Voicemails::get_content_uri() -> @AndroidNet.Uri? {
  match f_voicemail_contract_voicemails__content_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/VoicemailContract.Voicemails#DATE>
pub const VoicemailContract_Voicemails_DATE : String = "date"

///|
/// Docs: <https://developer.android.com/reference/android/provider/VoicemailContract.Voicemails#DELETED>
pub const VoicemailContract_Voicemails_DELETED : String = "deleted"

///|
/// Docs: <https://developer.android.com/reference/android/provider/VoicemailContract.Voicemails#DIRTY>
pub const VoicemailContract_Voicemails_DIRTY : String = "dirty"

///|
/// Docs: <https://developer.android.com/reference/android/provider/VoicemailContract.Voicemails#DIRTY_RETAIN>
pub const VoicemailContract_Voicemails_DIRTY_RETAIN : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/android/provider/VoicemailContract.Voicemails#DIR_TYPE>
pub const VoicemailContract_Voicemails_DIR_TYPE : String = "vnd.android.cursor.dir/voicemails"

///|
/// Docs: <https://developer.android.com/reference/android/provider/VoicemailContract.Voicemails#DURATION>
pub const VoicemailContract_Voicemails_DURATION : String = "duration"

///|
/// Docs: <https://developer.android.com/reference/android/provider/VoicemailContract.Voicemails#HAS_CONTENT>
pub const VoicemailContract_Voicemails_HAS_CONTENT : String = "has_content"

///|
/// Docs: <https://developer.android.com/reference/android/provider/VoicemailContract.Voicemails#IS_OMTP_VOICEMAIL>
pub const VoicemailContract_Voicemails_IS_OMTP_VOICEMAIL : String = "is_omtp_voicemail"

///|
/// Docs: <https://developer.android.com/reference/android/provider/VoicemailContract.Voicemails#IS_READ>
pub const VoicemailContract_Voicemails_IS_READ : String = "is_read"

///|
/// Docs: <https://developer.android.com/reference/android/provider/VoicemailContract.Voicemails#ITEM_TYPE>
pub const VoicemailContract_Voicemails_ITEM_TYPE : String = "vnd.android.cursor.item/voicemail"

///|
/// Docs: <https://developer.android.com/reference/android/provider/VoicemailContract.Voicemails#LAST_MODIFIED>
pub const VoicemailContract_Voicemails_LAST_MODIFIED : String = "last_modified"

///|
/// Docs: <https://developer.android.com/reference/android/provider/VoicemailContract.Voicemails#MIME_TYPE>
pub const VoicemailContract_Voicemails_MIME_TYPE : String = "mime_type"

///|
/// Docs: <https://developer.android.com/reference/android/provider/VoicemailContract.Voicemails#NEW>
pub const VoicemailContract_Voicemails_NEW : String = "new"

///|
/// Docs: <https://developer.android.com/reference/android/provider/VoicemailContract.Voicemails#NUMBER>
pub const VoicemailContract_Voicemails_NUMBER : String = "number"

///|
/// Docs: <https://developer.android.com/reference/android/provider/VoicemailContract.Voicemails#PHONE_ACCOUNT_COMPONENT_NAME>
pub const VoicemailContract_Voicemails_PHONE_ACCOUNT_COMPONENT_NAME : String = "subscription_component_name"

///|
/// Docs: <https://developer.android.com/reference/android/provider/VoicemailContract.Voicemails#PHONE_ACCOUNT_ID>
pub const VoicemailContract_Voicemails_PHONE_ACCOUNT_ID : String = "subscription_id"

///|
/// Docs: <https://developer.android.com/reference/android/provider/VoicemailContract.Voicemails#RESTORED>
pub const VoicemailContract_Voicemails_RESTORED : String = "restored"

///|
/// Docs: <https://developer.android.com/reference/android/provider/VoicemailContract.Voicemails#SOURCE_DATA>
pub const VoicemailContract_Voicemails_SOURCE_DATA : String = "source_data"

///|
/// Docs: <https://developer.android.com/reference/android/provider/VoicemailContract.Voicemails#SOURCE_PACKAGE>
pub const VoicemailContract_Voicemails_SOURCE_PACKAGE : String = "source_package"

///|
/// Docs: <https://developer.android.com/reference/android/provider/VoicemailContract.Voicemails#TRANSCRIPTION>
pub const VoicemailContract_Voicemails_TRANSCRIPTION : String = "transcription"

///|
let m_voicemail_contract_voicemails__build_source_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/VoicemailContract$Voicemails", b"buildSourceUri", b"(Ljava/lang/String;)Landroid/net/Uri;",
  true,
)

///|
/// A convenience method to build voicemail URI specific to a source package by appending `VoicemailContract#PARAM_KEY_SOURCE_PACKAGE` param to the base URI.
/// Docs: <https://developer.android.com/reference/android/provider/VoicemailContract.Voicemails#buildSourceUri(java.lang.String)>
pub fn VoicemailContract_Voicemails::build_source_uri(
  package_name : String,
) -> @AndroidNet.Uri? {
  let args = m_voicemail_contract_voicemails__build_source_uri.borrow_args(1)
  args.set_string(0, package_name)
  let value = m_voicemail_contract_voicemails__build_source_uri.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_voicemail_contract_voicemails__build_source_uri.release_args()
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] VoicemailContract_Voicemails::cast(
  obj : T,
) -> VoicemailContract_Voicemails? {
  @JniRuntime.cast(obj.as_jobject())
}
