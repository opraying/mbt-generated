///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.ContactStatusColumns>
/// java: android.provider.ContactsContract$ContactStatusColumns
pub struct ContactsContract_ContactStatusColumns(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContactsContract_ContactStatusColumns with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_ContactStatusColumns with fn from_jobject(
  obj,
) {
  ContactsContract_ContactStatusColumns(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_ContactStatusColumns with fn static_class_name() {
  Some(b"android/provider/ContactsContract$ContactStatusColumns")
}

///|
pub impl Eq for ContactsContract_ContactStatusColumns with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ContactsContract_ContactStatusColumns with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContactsContract_ContactStatusColumns with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContactsContract_ContactStatusColumns with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContactsContract_ContactStatusColumns with Eq::{equal, not_equal}

///|
pub extend ContactsContract_ContactStatusColumns with Hash::{hash_combine, hash}

///|
pub extend ContactsContract_ContactStatusColumns with Show::{output, to_string}

///|
pub impl @debug.Debug for ContactsContract_ContactStatusColumns with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ContactsContract_ContactStatusColumns",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContactsContract_ContactStatusColumns with @debug.Debug::{to_repr}

///|
pub(open) trait IsContactsContract_ContactStatusColumns {
  fn as_contacts_contract_contact_status_columns(Self) -> ContactsContract_ContactStatusColumns
}

///|
pub impl IsContactsContract_ContactStatusColumns for ContactsContract_ContactStatusColumns with fn as_contacts_contract_contact_status_columns(
  self,
) {
  self
}

///|
pub extend ContactsContract_ContactStatusColumns with IsContactsContract_ContactStatusColumns::{
  as_contacts_contract_contact_status_columns,
}

///|
pub impl @JavaLang.IsObject for ContactsContract_ContactStatusColumns with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContactsContract_ContactStatusColumns with @JavaLang.IsObject::{
  as_object,
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.ContactStatusColumns#CONTACT_CHAT_CAPABILITY>
pub const ContactsContract_ContactStatusColumns_CONTACT_CHAT_CAPABILITY : String = "contact_chat_capability"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.ContactStatusColumns#CONTACT_PRESENCE>
pub const ContactsContract_ContactStatusColumns_CONTACT_PRESENCE : String = "contact_presence"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.ContactStatusColumns#CONTACT_STATUS>
pub const ContactsContract_ContactStatusColumns_CONTACT_STATUS : String = "contact_status"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.ContactStatusColumns#CONTACT_STATUS_ICON>
pub const ContactsContract_ContactStatusColumns_CONTACT_STATUS_ICON : String = "contact_status_icon"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.ContactStatusColumns#CONTACT_STATUS_LABEL>
pub const ContactsContract_ContactStatusColumns_CONTACT_STATUS_LABEL : String = "contact_status_label"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.ContactStatusColumns#CONTACT_STATUS_RES_PACKAGE>
pub const ContactsContract_ContactStatusColumns_CONTACT_STATUS_RES_PACKAGE : String = "contact_status_res_package"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.ContactStatusColumns#CONTACT_STATUS_TIMESTAMP>
pub const ContactsContract_ContactStatusColumns_CONTACT_STATUS_TIMESTAMP : String = "contact_status_ts"

///|
pub fn[T : @JniRuntime.JavaObject] ContactsContract_ContactStatusColumns::cast(
  obj : T,
) -> ContactsContract_ContactStatusColumns? {
  @JniRuntime.cast(obj.as_jobject())
}
