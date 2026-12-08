///|
/// A sub-directory of a single raw contact that contains all of its `ContactsContract.Data` rows.
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.RawContacts.Data>
/// java: android.provider.ContactsContract$RawContacts$Data
pub struct ContactsContract_RawContacts_Data(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContactsContract_RawContacts_Data with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_RawContacts_Data with fn from_jobject(
  obj,
) {
  ContactsContract_RawContacts_Data(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_RawContacts_Data with fn static_class_name() {
  Some(b"android/provider/ContactsContract$RawContacts$Data")
}

///|
pub impl Eq for ContactsContract_RawContacts_Data with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ContactsContract_RawContacts_Data with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContactsContract_RawContacts_Data with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContactsContract_RawContacts_Data with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContactsContract_RawContacts_Data with Eq::{equal, not_equal}

///|
pub extend ContactsContract_RawContacts_Data with Hash::{hash_combine, hash}

///|
pub extend ContactsContract_RawContacts_Data with Show::{output, to_string}

///|
pub impl @debug.Debug for ContactsContract_RawContacts_Data with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ContactsContract_RawContacts_Data",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContactsContract_RawContacts_Data with @debug.Debug::{to_repr}

///|
pub(open) trait IsContactsContract_RawContacts_Data {
  fn as_contacts_contract_raw_contacts_data(Self) -> ContactsContract_RawContacts_Data
}

///|
pub impl IsContactsContract_RawContacts_Data for ContactsContract_RawContacts_Data with fn as_contacts_contract_raw_contacts_data(
  self,
) {
  self
}

///|
pub extend ContactsContract_RawContacts_Data with IsContactsContract_RawContacts_Data::{
  as_contacts_contract_raw_contacts_data,
}

///|
pub impl IsBaseColumns for ContactsContract_RawContacts_Data with fn as_base_columns(
  self,
) {
  BaseColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_RawContacts_Data with IsBaseColumns::{
  as_base_columns,
}

///|
pub impl IsContactsContract_DataColumns for ContactsContract_RawContacts_Data with fn as_contacts_contract_data_columns(
  self,
) {
  ContactsContract_DataColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_RawContacts_Data with IsContactsContract_DataColumns::{
  as_contacts_contract_data_columns,
}

///|
pub impl @JavaLang.IsObject for ContactsContract_RawContacts_Data with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContactsContract_RawContacts_Data with @JavaLang.IsObject::{
  as_object,
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.RawContacts.Data#CONTENT_DIRECTORY>
pub const ContactsContract_RawContacts_Data_CONTENT_DIRECTORY : String = "data"

///|
pub fn[T : @JniRuntime.JavaObject] ContactsContract_RawContacts_Data::cast(
  obj : T,
) -> ContactsContract_RawContacts_Data? {
  @JniRuntime.cast(obj.as_jobject())
}
