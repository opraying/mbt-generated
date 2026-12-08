///|
/// Constants for the raw contacts entities table, which can be thought of as an outer join of the raw_contacts table with the data table.
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.RawContactsEntity>
/// java: android.provider.ContactsContract$RawContactsEntity
pub struct ContactsContract_RawContactsEntity(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContactsContract_RawContactsEntity with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_RawContactsEntity with fn from_jobject(
  obj,
) {
  ContactsContract_RawContactsEntity(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_RawContactsEntity with fn static_class_name() {
  Some(b"android/provider/ContactsContract$RawContactsEntity")
}

///|
pub impl Eq for ContactsContract_RawContactsEntity with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ContactsContract_RawContactsEntity with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContactsContract_RawContactsEntity with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContactsContract_RawContactsEntity with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContactsContract_RawContactsEntity with Eq::{equal, not_equal}

///|
pub extend ContactsContract_RawContactsEntity with Hash::{hash_combine, hash}

///|
pub extend ContactsContract_RawContactsEntity with Show::{output, to_string}

///|
pub impl @debug.Debug for ContactsContract_RawContactsEntity with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ContactsContract_RawContactsEntity",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContactsContract_RawContactsEntity with @debug.Debug::{to_repr}

///|
pub(open) trait IsContactsContract_RawContactsEntity {
  fn as_contacts_contract_raw_contacts_entity(Self) -> ContactsContract_RawContactsEntity
}

///|
pub impl IsContactsContract_RawContactsEntity for ContactsContract_RawContactsEntity with fn as_contacts_contract_raw_contacts_entity(
  self,
) {
  self
}

///|
pub extend ContactsContract_RawContactsEntity with IsContactsContract_RawContactsEntity::{
  as_contacts_contract_raw_contacts_entity,
}

///|
pub impl IsBaseColumns for ContactsContract_RawContactsEntity with fn as_base_columns(
  self,
) {
  BaseColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_RawContactsEntity with IsBaseColumns::{
  as_base_columns,
}

///|
pub impl IsContactsContract_DataColumns for ContactsContract_RawContactsEntity with fn as_contacts_contract_data_columns(
  self,
) {
  ContactsContract_DataColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_RawContactsEntity with IsContactsContract_DataColumns::{
  as_contacts_contract_data_columns,
}

///|
pub impl IsContactsContract_RawContactsColumns for ContactsContract_RawContactsEntity with fn as_contacts_contract_raw_contacts_columns(
  self,
) {
  ContactsContract_RawContactsColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_RawContactsEntity with IsContactsContract_RawContactsColumns::{
  as_contacts_contract_raw_contacts_columns,
}

///|
pub impl @JavaLang.IsObject for ContactsContract_RawContactsEntity with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContactsContract_RawContactsEntity with @JavaLang.IsObject::{
  as_object,
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.RawContactsEntity#CONTENT_TYPE>
pub const ContactsContract_RawContactsEntity_CONTENT_TYPE : String = "vnd.android.cursor.dir/raw_contact_entity"

///|
let f_contacts_contract_raw_contacts_entity__content_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/ContactsContract$RawContactsEntity", b"CONTENT_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.RawContactsEntity#CONTENT_URI>
pub fn ContactsContract_RawContactsEntity::get_content_uri() -> @AndroidNet.Uri? {
  match f_contacts_contract_raw_contacts_entity__content_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.RawContactsEntity#DATA_ID>
pub const ContactsContract_RawContactsEntity_DATA_ID : String = "data_id"

///|
let f_contacts_contract_raw_contacts_entity__profile_content_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/ContactsContract$RawContactsEntity", b"PROFILE_CONTENT_URI",
  b"Landroid/net/Uri;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.RawContactsEntity#PROFILE_CONTENT_URI>
pub fn ContactsContract_RawContactsEntity::get_profile_content_uri() -> @AndroidNet.Uri? {
  match
    f_contacts_contract_raw_contacts_entity__profile_content_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ContactsContract_RawContactsEntity::cast(
  obj : T,
) -> ContactsContract_RawContactsEntity? {
  @JniRuntime.cast(obj.as_jobject())
}
