///|
/// Social status update columns.
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.StatusColumns>
/// java: android.provider.ContactsContract$StatusColumns
pub struct ContactsContract_StatusColumns(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContactsContract_StatusColumns with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_StatusColumns with fn from_jobject(
  obj,
) {
  ContactsContract_StatusColumns(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_StatusColumns with fn static_class_name() {
  Some(b"android/provider/ContactsContract$StatusColumns")
}

///|
pub impl Eq for ContactsContract_StatusColumns with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ContactsContract_StatusColumns with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContactsContract_StatusColumns with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContactsContract_StatusColumns with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContactsContract_StatusColumns with Eq::{equal, not_equal}

///|
pub extend ContactsContract_StatusColumns with Hash::{hash_combine, hash}

///|
pub extend ContactsContract_StatusColumns with Show::{output, to_string}

///|
pub impl @debug.Debug for ContactsContract_StatusColumns with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ContactsContract_StatusColumns",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContactsContract_StatusColumns with @debug.Debug::{to_repr}

///|
pub(open) trait IsContactsContract_StatusColumns {
  fn as_contacts_contract_status_columns(Self) -> ContactsContract_StatusColumns
}

///|
pub impl IsContactsContract_StatusColumns for ContactsContract_StatusColumns with fn as_contacts_contract_status_columns(
  self,
) {
  self
}

///|
pub extend ContactsContract_StatusColumns with IsContactsContract_StatusColumns::{
  as_contacts_contract_status_columns,
}

///|
pub impl @JavaLang.IsObject for ContactsContract_StatusColumns with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContactsContract_StatusColumns with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.StatusColumns#AVAILABLE>
pub const ContactsContract_StatusColumns_AVAILABLE : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.StatusColumns#AWAY>
pub const ContactsContract_StatusColumns_AWAY : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.StatusColumns#CAPABILITY_HAS_CAMERA>
pub const ContactsContract_StatusColumns_CAPABILITY_HAS_CAMERA : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.StatusColumns#CAPABILITY_HAS_VIDEO>
pub const ContactsContract_StatusColumns_CAPABILITY_HAS_VIDEO : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.StatusColumns#CAPABILITY_HAS_VOICE>
pub const ContactsContract_StatusColumns_CAPABILITY_HAS_VOICE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.StatusColumns#CHAT_CAPABILITY>
pub const ContactsContract_StatusColumns_CHAT_CAPABILITY : String = "chat_capability"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.StatusColumns#DO_NOT_DISTURB>
pub const ContactsContract_StatusColumns_DO_NOT_DISTURB : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.StatusColumns#IDLE>
pub const ContactsContract_StatusColumns_IDLE : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.StatusColumns#INVISIBLE>
pub const ContactsContract_StatusColumns_INVISIBLE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.StatusColumns#OFFLINE>
pub const ContactsContract_StatusColumns_OFFLINE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.StatusColumns#PRESENCE>
pub const ContactsContract_StatusColumns_PRESENCE : String = "mode"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.StatusColumns#PRESENCE_CUSTOM_STATUS>
pub const ContactsContract_StatusColumns_PRESENCE_CUSTOM_STATUS : String = "status"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.StatusColumns#PRESENCE_STATUS>
pub const ContactsContract_StatusColumns_PRESENCE_STATUS : String = "mode"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.StatusColumns#STATUS>
pub const ContactsContract_StatusColumns_STATUS : String = "status"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.StatusColumns#STATUS_ICON>
pub const ContactsContract_StatusColumns_STATUS_ICON : String = "status_icon"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.StatusColumns#STATUS_LABEL>
pub const ContactsContract_StatusColumns_STATUS_LABEL : String = "status_label"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.StatusColumns#STATUS_RES_PACKAGE>
pub const ContactsContract_StatusColumns_STATUS_RES_PACKAGE : String = "status_res_package"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.StatusColumns#STATUS_TIMESTAMP>
pub const ContactsContract_StatusColumns_STATUS_TIMESTAMP : String = "status_ts"

///|
pub fn[T : @JniRuntime.JavaObject] ContactsContract_StatusColumns::cast(
  obj : T,
) -> ContactsContract_StatusColumns? {
  @JniRuntime.cast(obj.as_jobject())
}
