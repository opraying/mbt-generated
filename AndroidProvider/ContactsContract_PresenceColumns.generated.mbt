///|
/// Additional data mixed in with `StatusColumns` to link back to specific `ContactsContract.Data#_ID` entries.
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.PresenceColumns>
/// java: android.provider.ContactsContract$PresenceColumns
pub struct ContactsContract_PresenceColumns(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContactsContract_PresenceColumns with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_PresenceColumns with fn from_jobject(
  obj,
) {
  ContactsContract_PresenceColumns(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_PresenceColumns with fn static_class_name() {
  Some(b"android/provider/ContactsContract$PresenceColumns")
}

///|
pub impl Eq for ContactsContract_PresenceColumns with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ContactsContract_PresenceColumns with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContactsContract_PresenceColumns with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContactsContract_PresenceColumns with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContactsContract_PresenceColumns with Eq::{equal, not_equal}

///|
pub extend ContactsContract_PresenceColumns with Hash::{hash_combine, hash}

///|
pub extend ContactsContract_PresenceColumns with Show::{output, to_string}

///|
pub impl @debug.Debug for ContactsContract_PresenceColumns with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ContactsContract_PresenceColumns",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContactsContract_PresenceColumns with @debug.Debug::{to_repr}

///|
pub(open) trait IsContactsContract_PresenceColumns {
  fn as_contacts_contract_presence_columns(Self) -> ContactsContract_PresenceColumns
}

///|
pub impl IsContactsContract_PresenceColumns for ContactsContract_PresenceColumns with fn as_contacts_contract_presence_columns(
  self,
) {
  self
}

///|
pub extend ContactsContract_PresenceColumns with IsContactsContract_PresenceColumns::{
  as_contacts_contract_presence_columns,
}

///|
pub impl @JavaLang.IsObject for ContactsContract_PresenceColumns with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContactsContract_PresenceColumns with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.PresenceColumns#CUSTOM_PROTOCOL>
pub const ContactsContract_PresenceColumns_CUSTOM_PROTOCOL : String = "custom_protocol"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.PresenceColumns#DATA_ID>
pub const ContactsContract_PresenceColumns_DATA_ID : String = "presence_data_id"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.PresenceColumns#IM_ACCOUNT>
pub const ContactsContract_PresenceColumns_IM_ACCOUNT : String = "im_account"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.PresenceColumns#IM_HANDLE>
pub const ContactsContract_PresenceColumns_IM_HANDLE : String = "im_handle"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.PresenceColumns#PROTOCOL>
pub const ContactsContract_PresenceColumns_PROTOCOL : String = "protocol"

///|
pub fn[T : @JniRuntime.JavaObject] ContactsContract_PresenceColumns::cast(
  obj : T,
) -> ContactsContract_PresenceColumns? {
  @JniRuntime.cast(obj.as_jobject())
}
