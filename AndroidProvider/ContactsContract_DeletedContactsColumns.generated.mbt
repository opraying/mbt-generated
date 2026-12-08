///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.DeletedContactsColumns>
/// java: android.provider.ContactsContract$DeletedContactsColumns
pub struct ContactsContract_DeletedContactsColumns(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContactsContract_DeletedContactsColumns with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_DeletedContactsColumns with fn from_jobject(
  obj,
) {
  ContactsContract_DeletedContactsColumns(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_DeletedContactsColumns with fn static_class_name() {
  Some(b"android/provider/ContactsContract$DeletedContactsColumns")
}

///|
pub impl Eq for ContactsContract_DeletedContactsColumns with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ContactsContract_DeletedContactsColumns with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContactsContract_DeletedContactsColumns with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContactsContract_DeletedContactsColumns with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContactsContract_DeletedContactsColumns with Eq::{equal, not_equal}

///|
pub extend ContactsContract_DeletedContactsColumns with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ContactsContract_DeletedContactsColumns with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ContactsContract_DeletedContactsColumns with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ContactsContract_DeletedContactsColumns",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContactsContract_DeletedContactsColumns with @debug.Debug::{to_repr}

///|
pub(open) trait IsContactsContract_DeletedContactsColumns {
  fn as_contacts_contract_deleted_contacts_columns(Self) -> ContactsContract_DeletedContactsColumns
}

///|
pub impl IsContactsContract_DeletedContactsColumns for ContactsContract_DeletedContactsColumns with fn as_contacts_contract_deleted_contacts_columns(
  self,
) {
  self
}

///|
pub extend ContactsContract_DeletedContactsColumns with IsContactsContract_DeletedContactsColumns::{
  as_contacts_contract_deleted_contacts_columns,
}

///|
pub impl @JavaLang.IsObject for ContactsContract_DeletedContactsColumns with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContactsContract_DeletedContactsColumns with @JavaLang.IsObject::{
  as_object,
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.DeletedContactsColumns#CONTACT_DELETED_TIMESTAMP>
pub const ContactsContract_DeletedContactsColumns_CONTACT_DELETED_TIMESTAMP : String = "contact_deleted_timestamp"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.DeletedContactsColumns#CONTACT_ID>
pub const ContactsContract_DeletedContactsColumns_CONTACT_ID : String = "contact_id"

///|
pub fn[T : @JniRuntime.JavaObject] ContactsContract_DeletedContactsColumns::cast(
  obj : T,
) -> ContactsContract_DeletedContactsColumns? {
  @JniRuntime.cast(obj.as_jobject())
}
