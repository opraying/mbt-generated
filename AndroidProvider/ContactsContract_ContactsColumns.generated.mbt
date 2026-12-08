///|
/// Columns of `ContactsContract.Contacts` that refer to intrinsic properties of the contact, as opposed to the user-specified options found in `ContactOptionsColumns`.
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.ContactsColumns>
/// java: android.provider.ContactsContract$ContactsColumns
pub struct ContactsContract_ContactsColumns(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContactsContract_ContactsColumns with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_ContactsColumns with fn from_jobject(
  obj,
) {
  ContactsContract_ContactsColumns(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_ContactsColumns with fn static_class_name() {
  Some(b"android/provider/ContactsContract$ContactsColumns")
}

///|
pub impl Eq for ContactsContract_ContactsColumns with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ContactsContract_ContactsColumns with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContactsContract_ContactsColumns with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContactsContract_ContactsColumns with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContactsContract_ContactsColumns with Eq::{equal, not_equal}

///|
pub extend ContactsContract_ContactsColumns with Hash::{hash_combine, hash}

///|
pub extend ContactsContract_ContactsColumns with Show::{output, to_string}

///|
pub impl @debug.Debug for ContactsContract_ContactsColumns with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ContactsContract_ContactsColumns",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContactsContract_ContactsColumns with @debug.Debug::{to_repr}

///|
pub(open) trait IsContactsContract_ContactsColumns {
  fn as_contacts_contract_contacts_columns(Self) -> ContactsContract_ContactsColumns
}

///|
pub impl IsContactsContract_ContactsColumns for ContactsContract_ContactsColumns with fn as_contacts_contract_contacts_columns(
  self,
) {
  self
}

///|
pub extend ContactsContract_ContactsColumns with IsContactsContract_ContactsColumns::{
  as_contacts_contract_contacts_columns,
}

///|
pub impl @JavaLang.IsObject for ContactsContract_ContactsColumns with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContactsContract_ContactsColumns with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.ContactsColumns#CONTACT_LAST_UPDATED_TIMESTAMP>
pub const ContactsContract_ContactsColumns_CONTACT_LAST_UPDATED_TIMESTAMP : String = "contact_last_updated_timestamp"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.ContactsColumns#DISPLAY_NAME>
pub const ContactsContract_ContactsColumns_DISPLAY_NAME : String = "display_name"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.ContactsColumns#HAS_PHONE_NUMBER>
pub const ContactsContract_ContactsColumns_HAS_PHONE_NUMBER : String = "has_phone_number"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.ContactsColumns#IN_DEFAULT_DIRECTORY>
pub const ContactsContract_ContactsColumns_IN_DEFAULT_DIRECTORY : String = "in_default_directory"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.ContactsColumns#IN_VISIBLE_GROUP>
pub const ContactsContract_ContactsColumns_IN_VISIBLE_GROUP : String = "in_visible_group"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.ContactsColumns#IS_USER_PROFILE>
pub const ContactsContract_ContactsColumns_IS_USER_PROFILE : String = "is_user_profile"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.ContactsColumns#LOOKUP_KEY>
pub const ContactsContract_ContactsColumns_LOOKUP_KEY : String = "lookup"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.ContactsColumns#NAME_RAW_CONTACT_ID>
pub const ContactsContract_ContactsColumns_NAME_RAW_CONTACT_ID : String = "name_raw_contact_id"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.ContactsColumns#PHOTO_FILE_ID>
pub const ContactsContract_ContactsColumns_PHOTO_FILE_ID : String = "photo_file_id"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.ContactsColumns#PHOTO_ID>
pub const ContactsContract_ContactsColumns_PHOTO_ID : String = "photo_id"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.ContactsColumns#PHOTO_THUMBNAIL_URI>
pub const ContactsContract_ContactsColumns_PHOTO_THUMBNAIL_URI : String = "photo_thumb_uri"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.ContactsColumns#PHOTO_URI>
pub const ContactsContract_ContactsColumns_PHOTO_URI : String = "photo_uri"

///|
pub fn[T : @JniRuntime.JavaObject] ContactsContract_ContactsColumns::cast(
  obj : T,
) -> ContactsContract_ContactsColumns? {
  @JniRuntime.cast(obj.as_jobject())
}
