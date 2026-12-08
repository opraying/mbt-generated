///|
/// Contact name and contact name metadata columns in the RawContacts table.
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.ContactNameColumns>
/// java: android.provider.ContactsContract$ContactNameColumns
pub struct ContactsContract_ContactNameColumns(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContactsContract_ContactNameColumns with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_ContactNameColumns with fn from_jobject(
  obj,
) {
  ContactsContract_ContactNameColumns(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_ContactNameColumns with fn static_class_name() {
  Some(b"android/provider/ContactsContract$ContactNameColumns")
}

///|
pub impl Eq for ContactsContract_ContactNameColumns with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ContactsContract_ContactNameColumns with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContactsContract_ContactNameColumns with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContactsContract_ContactNameColumns with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContactsContract_ContactNameColumns with Eq::{equal, not_equal}

///|
pub extend ContactsContract_ContactNameColumns with Hash::{hash_combine, hash}

///|
pub extend ContactsContract_ContactNameColumns with Show::{output, to_string}

///|
pub impl @debug.Debug for ContactsContract_ContactNameColumns with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ContactsContract_ContactNameColumns",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContactsContract_ContactNameColumns with @debug.Debug::{to_repr}

///|
pub(open) trait IsContactsContract_ContactNameColumns {
  fn as_contacts_contract_contact_name_columns(Self) -> ContactsContract_ContactNameColumns
}

///|
pub impl IsContactsContract_ContactNameColumns for ContactsContract_ContactNameColumns with fn as_contacts_contract_contact_name_columns(
  self,
) {
  self
}

///|
pub extend ContactsContract_ContactNameColumns with IsContactsContract_ContactNameColumns::{
  as_contacts_contract_contact_name_columns,
}

///|
pub impl @JavaLang.IsObject for ContactsContract_ContactNameColumns with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContactsContract_ContactNameColumns with @JavaLang.IsObject::{
  as_object,
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.ContactNameColumns#DISPLAY_NAME_ALTERNATIVE>
pub const ContactsContract_ContactNameColumns_DISPLAY_NAME_ALTERNATIVE : String = "display_name_alt"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.ContactNameColumns#DISPLAY_NAME_PRIMARY>
pub const ContactsContract_ContactNameColumns_DISPLAY_NAME_PRIMARY : String = "display_name"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.ContactNameColumns#DISPLAY_NAME_SOURCE>
pub const ContactsContract_ContactNameColumns_DISPLAY_NAME_SOURCE : String = "display_name_source"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.ContactNameColumns#PHONETIC_NAME>
pub const ContactsContract_ContactNameColumns_PHONETIC_NAME : String = "phonetic_name"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.ContactNameColumns#PHONETIC_NAME_STYLE>
pub const ContactsContract_ContactNameColumns_PHONETIC_NAME_STYLE : String = "phonetic_name_style"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.ContactNameColumns#SORT_KEY_ALTERNATIVE>
pub const ContactsContract_ContactNameColumns_SORT_KEY_ALTERNATIVE : String = "sort_key_alt"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.ContactNameColumns#SORT_KEY_PRIMARY>
pub const ContactsContract_ContactNameColumns_SORT_KEY_PRIMARY : String = "sort_key"

///|
pub fn[T : @JniRuntime.JavaObject] ContactsContract_ContactNameColumns::cast(
  obj : T,
) -> ContactsContract_ContactNameColumns? {
  @JniRuntime.cast(obj.as_jobject())
}
