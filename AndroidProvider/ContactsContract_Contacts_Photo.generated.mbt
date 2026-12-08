///|
/// A read-only sub-directory of a single contact that contains the contact's primary photo.
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Contacts.Photo>
/// java: android.provider.ContactsContract$Contacts$Photo
pub struct ContactsContract_Contacts_Photo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContactsContract_Contacts_Photo with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_Contacts_Photo with fn from_jobject(
  obj,
) {
  ContactsContract_Contacts_Photo(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_Contacts_Photo with fn static_class_name() {
  Some(b"android/provider/ContactsContract$Contacts$Photo")
}

///|
pub impl Eq for ContactsContract_Contacts_Photo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ContactsContract_Contacts_Photo with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContactsContract_Contacts_Photo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContactsContract_Contacts_Photo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContactsContract_Contacts_Photo with Eq::{equal, not_equal}

///|
pub extend ContactsContract_Contacts_Photo with Hash::{hash_combine, hash}

///|
pub extend ContactsContract_Contacts_Photo with Show::{output, to_string}

///|
pub impl @debug.Debug for ContactsContract_Contacts_Photo with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ContactsContract_Contacts_Photo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContactsContract_Contacts_Photo with @debug.Debug::{to_repr}

///|
pub(open) trait IsContactsContract_Contacts_Photo {
  fn as_contacts_contract_contacts_photo(Self) -> ContactsContract_Contacts_Photo
}

///|
pub impl IsContactsContract_Contacts_Photo for ContactsContract_Contacts_Photo with fn as_contacts_contract_contacts_photo(
  self,
) {
  self
}

///|
pub extend ContactsContract_Contacts_Photo with IsContactsContract_Contacts_Photo::{
  as_contacts_contract_contacts_photo,
}

///|
pub impl IsBaseColumns for ContactsContract_Contacts_Photo with fn as_base_columns(
  self,
) {
  BaseColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_Contacts_Photo with IsBaseColumns::{as_base_columns}

///|
pub impl IsContactsContract_ContactNameColumns for ContactsContract_Contacts_Photo with fn as_contacts_contract_contact_name_columns(
  self,
) {
  ContactsContract_ContactNameColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_Contacts_Photo with IsContactsContract_ContactNameColumns::{
  as_contacts_contract_contact_name_columns,
}

///|
pub impl IsContactsContract_ContactOptionsColumns for ContactsContract_Contacts_Photo with fn as_contacts_contract_contact_options_columns(
  self,
) {
  ContactsContract_ContactOptionsColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_Contacts_Photo with IsContactsContract_ContactOptionsColumns::{
  as_contacts_contract_contact_options_columns,
}

///|
pub impl IsContactsContract_ContactStatusColumns for ContactsContract_Contacts_Photo with fn as_contacts_contract_contact_status_columns(
  self,
) {
  ContactsContract_ContactStatusColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_Contacts_Photo with IsContactsContract_ContactStatusColumns::{
  as_contacts_contract_contact_status_columns,
}

///|
pub impl IsContactsContract_ContactsColumns for ContactsContract_Contacts_Photo with fn as_contacts_contract_contacts_columns(
  self,
) {
  ContactsContract_ContactsColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_Contacts_Photo with IsContactsContract_ContactsColumns::{
  as_contacts_contract_contacts_columns,
}

///|
pub impl IsContactsContract_DataColumns for ContactsContract_Contacts_Photo with fn as_contacts_contract_data_columns(
  self,
) {
  ContactsContract_DataColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_Contacts_Photo with IsContactsContract_DataColumns::{
  as_contacts_contract_data_columns,
}

///|
pub impl IsContactsContract_DataColumnsWithJoins for ContactsContract_Contacts_Photo with fn as_contacts_contract_data_columns_with_joins(
  self,
) {
  ContactsContract_DataColumnsWithJoins::from_jobject(self.0)
}

///|
pub extend ContactsContract_Contacts_Photo with IsContactsContract_DataColumnsWithJoins::{
  as_contacts_contract_data_columns_with_joins,
}

///|
pub impl IsContactsContract_DataUsageStatColumns for ContactsContract_Contacts_Photo with fn as_contacts_contract_data_usage_stat_columns(
  self,
) {
  ContactsContract_DataUsageStatColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_Contacts_Photo with IsContactsContract_DataUsageStatColumns::{
  as_contacts_contract_data_usage_stat_columns,
}

///|
pub impl IsContactsContract_RawContactsColumns for ContactsContract_Contacts_Photo with fn as_contacts_contract_raw_contacts_columns(
  self,
) {
  ContactsContract_RawContactsColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_Contacts_Photo with IsContactsContract_RawContactsColumns::{
  as_contacts_contract_raw_contacts_columns,
}

///|
pub impl IsContactsContract_StatusColumns for ContactsContract_Contacts_Photo with fn as_contacts_contract_status_columns(
  self,
) {
  ContactsContract_StatusColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_Contacts_Photo with IsContactsContract_StatusColumns::{
  as_contacts_contract_status_columns,
}

///|
pub impl @JavaLang.IsObject for ContactsContract_Contacts_Photo with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContactsContract_Contacts_Photo with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Contacts.Photo#CONTENT_DIRECTORY>
pub const ContactsContract_Contacts_Photo_CONTENT_DIRECTORY : String = "photo"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Contacts.Photo#DISPLAY_PHOTO>
pub const ContactsContract_Contacts_Photo_DISPLAY_PHOTO : String = "display_photo"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Contacts.Photo#PHOTO>
pub const ContactsContract_Contacts_Photo_PHOTO : String = "data15"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Contacts.Photo#PHOTO_FILE_ID>
pub const ContactsContract_Contacts_Photo_PHOTO_FILE_ID : String = "data14"

///|
pub fn[T : @JniRuntime.JavaObject] ContactsContract_Contacts_Photo::cast(
  obj : T,
) -> ContactsContract_Contacts_Photo? {
  @JniRuntime.cast(obj.as_jobject())
}
