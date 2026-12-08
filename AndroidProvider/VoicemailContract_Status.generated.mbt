///|
/// Defines fields exposed through the /status path of this content provider.
/// Docs: <https://developer.android.com/reference/android/provider/VoicemailContract.Status>
/// java: android.provider.VoicemailContract$Status
pub struct VoicemailContract_Status(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for VoicemailContract_Status with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for VoicemailContract_Status with fn from_jobject(
  obj,
) {
  VoicemailContract_Status(obj)
}

///|
pub impl @JniRuntime.JavaObject for VoicemailContract_Status with fn static_class_name() {
  Some(b"android/provider/VoicemailContract$Status")
}

///|
pub impl Eq for VoicemailContract_Status with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for VoicemailContract_Status with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for VoicemailContract_Status with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend VoicemailContract_Status with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend VoicemailContract_Status with Eq::{equal, not_equal}

///|
pub extend VoicemailContract_Status with Hash::{hash_combine, hash}

///|
pub extend VoicemailContract_Status with Show::{output, to_string}

///|
pub impl @debug.Debug for VoicemailContract_Status with fn to_repr(self) {
  @debug.Repr::opaque_(
    "VoicemailContract_Status",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend VoicemailContract_Status with @debug.Debug::{to_repr}

///|
pub(open) trait IsVoicemailContract_Status {
  fn as_voicemail_contract_status(Self) -> VoicemailContract_Status
}

///|
pub impl IsVoicemailContract_Status for VoicemailContract_Status with fn as_voicemail_contract_status(
  self,
) {
  self
}

///|
pub extend VoicemailContract_Status with IsVoicemailContract_Status::{
  as_voicemail_contract_status,
}

///|
pub impl IsBaseColumns for VoicemailContract_Status with fn as_base_columns(
  self,
) {
  BaseColumns::from_jobject(self.0)
}

///|
pub extend VoicemailContract_Status with IsBaseColumns::{as_base_columns}

///|
pub impl @JavaLang.IsObject for VoicemailContract_Status with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend VoicemailContract_Status with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/VoicemailContract.Status#CONFIGURATION_STATE>
pub const VoicemailContract_Status_CONFIGURATION_STATE : String = "configuration_state"

///|
/// Docs: <https://developer.android.com/reference/android/provider/VoicemailContract.Status#CONFIGURATION_STATE_CAN_BE_CONFIGURED>
pub const VoicemailContract_Status_CONFIGURATION_STATE_CAN_BE_CONFIGURED : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/provider/VoicemailContract.Status#CONFIGURATION_STATE_CONFIGURING>
pub const VoicemailContract_Status_CONFIGURATION_STATE_CONFIGURING : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/provider/VoicemailContract.Status#CONFIGURATION_STATE_DISABLED>
pub const VoicemailContract_Status_CONFIGURATION_STATE_DISABLED : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/provider/VoicemailContract.Status#CONFIGURATION_STATE_FAILED>
pub const VoicemailContract_Status_CONFIGURATION_STATE_FAILED : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/provider/VoicemailContract.Status#CONFIGURATION_STATE_NOT_CONFIGURED>
pub const VoicemailContract_Status_CONFIGURATION_STATE_NOT_CONFIGURED : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/provider/VoicemailContract.Status#CONFIGURATION_STATE_OK>
pub const VoicemailContract_Status_CONFIGURATION_STATE_OK : Int32 = 0

///|
let f_voicemail_contract_status__content_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/VoicemailContract$Status", b"CONTENT_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/VoicemailContract.Status#CONTENT_URI>
pub fn VoicemailContract_Status::get_content_uri() -> @AndroidNet.Uri? {
  match f_voicemail_contract_status__content_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/VoicemailContract.Status#DATA_CHANNEL_STATE>
pub const VoicemailContract_Status_DATA_CHANNEL_STATE : String = "data_channel_state"

///|
/// Docs: <https://developer.android.com/reference/android/provider/VoicemailContract.Status#DATA_CHANNEL_STATE_BAD_CONFIGURATION>
pub const VoicemailContract_Status_DATA_CHANNEL_STATE_BAD_CONFIGURATION : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/provider/VoicemailContract.Status#DATA_CHANNEL_STATE_COMMUNICATION_ERROR>
pub const VoicemailContract_Status_DATA_CHANNEL_STATE_COMMUNICATION_ERROR : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/provider/VoicemailContract.Status#DATA_CHANNEL_STATE_NO_CONNECTION>
pub const VoicemailContract_Status_DATA_CHANNEL_STATE_NO_CONNECTION : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/provider/VoicemailContract.Status#DATA_CHANNEL_STATE_NO_CONNECTION_CELLULAR_REQUIRED>
pub const VoicemailContract_Status_DATA_CHANNEL_STATE_NO_CONNECTION_CELLULAR_REQUIRED : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/provider/VoicemailContract.Status#DATA_CHANNEL_STATE_OK>
pub const VoicemailContract_Status_DATA_CHANNEL_STATE_OK : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/provider/VoicemailContract.Status#DATA_CHANNEL_STATE_SERVER_CONNECTION_ERROR>
pub const VoicemailContract_Status_DATA_CHANNEL_STATE_SERVER_CONNECTION_ERROR : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/android/provider/VoicemailContract.Status#DATA_CHANNEL_STATE_SERVER_ERROR>
pub const VoicemailContract_Status_DATA_CHANNEL_STATE_SERVER_ERROR : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/provider/VoicemailContract.Status#DIR_TYPE>
pub const VoicemailContract_Status_DIR_TYPE : String = "vnd.android.cursor.dir/voicemail.source.status"

///|
/// Docs: <https://developer.android.com/reference/android/provider/VoicemailContract.Status#ITEM_TYPE>
pub const VoicemailContract_Status_ITEM_TYPE : String = "vnd.android.cursor.item/voicemail.source.status"

///|
/// Docs: <https://developer.android.com/reference/android/provider/VoicemailContract.Status#NOTIFICATION_CHANNEL_STATE>
pub const VoicemailContract_Status_NOTIFICATION_CHANNEL_STATE : String = "notification_channel_state"

///|
/// Docs: <https://developer.android.com/reference/android/provider/VoicemailContract.Status#NOTIFICATION_CHANNEL_STATE_MESSAGE_WAITING>
pub const VoicemailContract_Status_NOTIFICATION_CHANNEL_STATE_MESSAGE_WAITING : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/provider/VoicemailContract.Status#NOTIFICATION_CHANNEL_STATE_NO_CONNECTION>
pub const VoicemailContract_Status_NOTIFICATION_CHANNEL_STATE_NO_CONNECTION : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/provider/VoicemailContract.Status#NOTIFICATION_CHANNEL_STATE_OK>
pub const VoicemailContract_Status_NOTIFICATION_CHANNEL_STATE_OK : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/provider/VoicemailContract.Status#PHONE_ACCOUNT_COMPONENT_NAME>
pub const VoicemailContract_Status_PHONE_ACCOUNT_COMPONENT_NAME : String = "phone_account_component_name"

///|
/// Docs: <https://developer.android.com/reference/android/provider/VoicemailContract.Status#PHONE_ACCOUNT_ID>
pub const VoicemailContract_Status_PHONE_ACCOUNT_ID : String = "phone_account_id"

///|
/// Docs: <https://developer.android.com/reference/android/provider/VoicemailContract.Status#QUOTA_OCCUPIED>
pub const VoicemailContract_Status_QUOTA_OCCUPIED : String = "quota_occupied"

///|
/// Docs: <https://developer.android.com/reference/android/provider/VoicemailContract.Status#QUOTA_TOTAL>
pub const VoicemailContract_Status_QUOTA_TOTAL : String = "quota_total"

///|
/// Docs: <https://developer.android.com/reference/android/provider/VoicemailContract.Status#QUOTA_UNAVAILABLE>
pub const VoicemailContract_Status_QUOTA_UNAVAILABLE : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/android/provider/VoicemailContract.Status#SETTINGS_URI>
pub const VoicemailContract_Status_SETTINGS_URI : String = "settings_uri"

///|
/// Docs: <https://developer.android.com/reference/android/provider/VoicemailContract.Status#SOURCE_PACKAGE>
pub const VoicemailContract_Status_SOURCE_PACKAGE : String = "source_package"

///|
/// Docs: <https://developer.android.com/reference/android/provider/VoicemailContract.Status#SOURCE_TYPE>
pub const VoicemailContract_Status_SOURCE_TYPE : String = "source_type"

///|
/// Docs: <https://developer.android.com/reference/android/provider/VoicemailContract.Status#VOICEMAIL_ACCESS_URI>
pub const VoicemailContract_Status_VOICEMAIL_ACCESS_URI : String = "voicemail_access_uri"

///|
let m_voicemail_contract_status__build_source_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/VoicemailContract$Status", b"buildSourceUri", b"(Ljava/lang/String;)Landroid/net/Uri;",
  true,
)

///|
/// A convenience method to build status URI specific to a source package by appending `VoicemailContract#PARAM_KEY_SOURCE_PACKAGE` param to the base URI.
/// Docs: <https://developer.android.com/reference/android/provider/VoicemailContract.Status#buildSourceUri(java.lang.String)>
pub fn VoicemailContract_Status::build_source_uri(
  package_name : String,
) -> @AndroidNet.Uri? {
  let args = m_voicemail_contract_status__build_source_uri.borrow_args(1)
  args.set_string(0, package_name)
  let value = m_voicemail_contract_status__build_source_uri.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_voicemail_contract_status__build_source_uri.release_args()
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] VoicemailContract_Status::cast(
  obj : T,
) -> VoicemailContract_Status? {
  @JniRuntime.cast(obj.as_jobject())
}
