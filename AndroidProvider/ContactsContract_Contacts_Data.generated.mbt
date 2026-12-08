///|
/// A sub-directory of a single contact that contains all of the constituent raw contact `ContactsContract.Data` rows.
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Contacts.Data>
/// java: android.provider.ContactsContract$Contacts$Data
pub struct ContactsContract_Contacts_Data(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContactsContract_Contacts_Data with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_Contacts_Data with fn from_jobject(
  obj,
) {
  ContactsContract_Contacts_Data(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_Contacts_Data with fn static_class_name() {
  Some(b"android/provider/ContactsContract$Contacts$Data")
}

///|
pub impl Eq for ContactsContract_Contacts_Data with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ContactsContract_Contacts_Data with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContactsContract_Contacts_Data with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContactsContract_Contacts_Data with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContactsContract_Contacts_Data with Eq::{equal, not_equal}

///|
pub extend ContactsContract_Contacts_Data with Hash::{hash_combine, hash}

///|
pub extend ContactsContract_Contacts_Data with Show::{output, to_string}

///|
pub impl @debug.Debug for ContactsContract_Contacts_Data with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ContactsContract_Contacts_Data",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContactsContract_Contacts_Data with @debug.Debug::{to_repr}

///|
pub(open) trait IsContactsContract_Contacts_Data {
  fn as_contacts_contract_contacts_data(Self) -> ContactsContract_Contacts_Data
}

///|
pub impl IsContactsContract_Contacts_Data for ContactsContract_Contacts_Data with fn as_contacts_contract_contacts_data(
  self,
) {
  self
}

///|
pub extend ContactsContract_Contacts_Data with IsContactsContract_Contacts_Data::{
  as_contacts_contract_contacts_data,
}

///|
pub impl IsBaseColumns for ContactsContract_Contacts_Data with fn as_base_columns(
  self,
) {
  BaseColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_Contacts_Data with IsBaseColumns::{as_base_columns}

///|
pub impl IsContactsContract_DataColumns for ContactsContract_Contacts_Data with fn as_contacts_contract_data_columns(
  self,
) {
  ContactsContract_DataColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_Contacts_Data with IsContactsContract_DataColumns::{
  as_contacts_contract_data_columns,
}

///|
pub impl @JavaLang.IsObject for ContactsContract_Contacts_Data with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContactsContract_Contacts_Data with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Contacts.Data#CONTENT_DIRECTORY>
pub const ContactsContract_Contacts_Data_CONTENT_DIRECTORY : String = "data"

///|
pub fn[T : @JniRuntime.JavaObject] ContactsContract_Contacts_Data::cast(
  obj : T,
) -> ContactsContract_Contacts_Data? {
  @JniRuntime.cast(obj.as_jobject())
}
