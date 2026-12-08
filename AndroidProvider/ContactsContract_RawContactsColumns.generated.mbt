///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.RawContactsColumns>
/// java: android.provider.ContactsContract$RawContactsColumns
pub struct ContactsContract_RawContactsColumns(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContactsContract_RawContactsColumns with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_RawContactsColumns with fn from_jobject(
  obj,
) {
  ContactsContract_RawContactsColumns(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_RawContactsColumns with fn static_class_name() {
  Some(b"android/provider/ContactsContract$RawContactsColumns")
}

///|
pub impl Eq for ContactsContract_RawContactsColumns with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ContactsContract_RawContactsColumns with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContactsContract_RawContactsColumns with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContactsContract_RawContactsColumns with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContactsContract_RawContactsColumns with Eq::{equal, not_equal}

///|
pub extend ContactsContract_RawContactsColumns with Hash::{hash_combine, hash}

///|
pub extend ContactsContract_RawContactsColumns with Show::{output, to_string}

///|
pub impl @debug.Debug for ContactsContract_RawContactsColumns with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ContactsContract_RawContactsColumns",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContactsContract_RawContactsColumns with @debug.Debug::{to_repr}

///|
pub(open) trait IsContactsContract_RawContactsColumns {
  fn as_contacts_contract_raw_contacts_columns(Self) -> ContactsContract_RawContactsColumns
}

///|
pub impl IsContactsContract_RawContactsColumns for ContactsContract_RawContactsColumns with fn as_contacts_contract_raw_contacts_columns(
  self,
) {
  self
}

///|
pub extend ContactsContract_RawContactsColumns with IsContactsContract_RawContactsColumns::{
  as_contacts_contract_raw_contacts_columns,
}

///|
pub impl @JavaLang.IsObject for ContactsContract_RawContactsColumns with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContactsContract_RawContactsColumns with @JavaLang.IsObject::{
  as_object,
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.RawContactsColumns#ACCOUNT_TYPE_AND_DATA_SET>
pub const ContactsContract_RawContactsColumns_ACCOUNT_TYPE_AND_DATA_SET : String = "account_type_and_data_set"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.RawContactsColumns#AGGREGATION_MODE>
pub const ContactsContract_RawContactsColumns_AGGREGATION_MODE : String = "aggregation_mode"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.RawContactsColumns#BACKUP_ID>
pub const ContactsContract_RawContactsColumns_BACKUP_ID : String = "backup_id"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.RawContactsColumns#CONTACT_ID>
pub const ContactsContract_RawContactsColumns_CONTACT_ID : String = "contact_id"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.RawContactsColumns#DATA_SET>
pub const ContactsContract_RawContactsColumns_DATA_SET : String = "data_set"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.RawContactsColumns#DELETED>
pub const ContactsContract_RawContactsColumns_DELETED : String = "deleted"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.RawContactsColumns#METADATA_DIRTY>
pub const ContactsContract_RawContactsColumns_METADATA_DIRTY : String = "metadata_dirty"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.RawContactsColumns#RAW_CONTACT_IS_READ_ONLY>
pub const ContactsContract_RawContactsColumns_RAW_CONTACT_IS_READ_ONLY : String = "raw_contact_is_read_only"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.RawContactsColumns#RAW_CONTACT_IS_USER_PROFILE>
pub const ContactsContract_RawContactsColumns_RAW_CONTACT_IS_USER_PROFILE : String = "raw_contact_is_user_profile"

///|
pub fn[T : @JniRuntime.JavaObject] ContactsContract_RawContactsColumns::cast(
  obj : T,
) -> ContactsContract_RawContactsColumns? {
  @JniRuntime.cast(obj.as_jobject())
}
