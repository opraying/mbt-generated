///|
/// A sub-directory of a single raw contact that contains all of its `ContactsContract.Data` rows.
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.RawContacts.Entity>
/// java: android.provider.ContactsContract$RawContacts$Entity
pub struct ContactsContract_RawContacts_Entity(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContactsContract_RawContacts_Entity with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_RawContacts_Entity with fn from_jobject(
  obj,
) {
  ContactsContract_RawContacts_Entity(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_RawContacts_Entity with fn static_class_name() {
  Some(b"android/provider/ContactsContract$RawContacts$Entity")
}

///|
pub impl Eq for ContactsContract_RawContacts_Entity with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ContactsContract_RawContacts_Entity with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContactsContract_RawContacts_Entity with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContactsContract_RawContacts_Entity with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContactsContract_RawContacts_Entity with Eq::{equal, not_equal}

///|
pub extend ContactsContract_RawContacts_Entity with Hash::{hash_combine, hash}

///|
pub extend ContactsContract_RawContacts_Entity with Show::{output, to_string}

///|
pub impl @debug.Debug for ContactsContract_RawContacts_Entity with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ContactsContract_RawContacts_Entity",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContactsContract_RawContacts_Entity with @debug.Debug::{to_repr}

///|
pub(open) trait IsContactsContract_RawContacts_Entity {
  fn as_contacts_contract_raw_contacts_entity(Self) -> ContactsContract_RawContacts_Entity
}

///|
pub impl IsContactsContract_RawContacts_Entity for ContactsContract_RawContacts_Entity with fn as_contacts_contract_raw_contacts_entity(
  self,
) {
  self
}

///|
pub extend ContactsContract_RawContacts_Entity with IsContactsContract_RawContacts_Entity::{
  as_contacts_contract_raw_contacts_entity,
}

///|
pub impl IsBaseColumns for ContactsContract_RawContacts_Entity with fn as_base_columns(
  self,
) {
  BaseColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_RawContacts_Entity with IsBaseColumns::{
  as_base_columns,
}

///|
pub impl IsContactsContract_DataColumns for ContactsContract_RawContacts_Entity with fn as_contacts_contract_data_columns(
  self,
) {
  ContactsContract_DataColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_RawContacts_Entity with IsContactsContract_DataColumns::{
  as_contacts_contract_data_columns,
}

///|
pub impl @JavaLang.IsObject for ContactsContract_RawContacts_Entity with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContactsContract_RawContacts_Entity with @JavaLang.IsObject::{
  as_object,
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.RawContacts.Entity#CONTENT_DIRECTORY>
pub const ContactsContract_RawContacts_Entity_CONTENT_DIRECTORY : String = "entity"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.RawContacts.Entity#DATA_ID>
pub const ContactsContract_RawContacts_Entity_DATA_ID : String = "data_id"

///|
pub fn[T : @JniRuntime.JavaObject] ContactsContract_RawContacts_Entity::cast(
  obj : T,
) -> ContactsContract_RawContacts_Entity? {
  @JniRuntime.cast(obj.as_jobject())
}
