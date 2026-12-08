///|
/// Columns of `ContactsContract.Contacts` that track the user's preferences for, or interactions with, the contact.
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.ContactOptionsColumns>
/// java: android.provider.ContactsContract$ContactOptionsColumns
pub struct ContactsContract_ContactOptionsColumns(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContactsContract_ContactOptionsColumns with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_ContactOptionsColumns with fn from_jobject(
  obj,
) {
  ContactsContract_ContactOptionsColumns(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_ContactOptionsColumns with fn static_class_name() {
  Some(b"android/provider/ContactsContract$ContactOptionsColumns")
}

///|
pub impl Eq for ContactsContract_ContactOptionsColumns with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ContactsContract_ContactOptionsColumns with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContactsContract_ContactOptionsColumns with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContactsContract_ContactOptionsColumns with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContactsContract_ContactOptionsColumns with Eq::{equal, not_equal}

///|
pub extend ContactsContract_ContactOptionsColumns with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ContactsContract_ContactOptionsColumns with Show::{output, to_string}

///|
pub impl @debug.Debug for ContactsContract_ContactOptionsColumns with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ContactsContract_ContactOptionsColumns",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContactsContract_ContactOptionsColumns with @debug.Debug::{to_repr}

///|
pub(open) trait IsContactsContract_ContactOptionsColumns {
  fn as_contacts_contract_contact_options_columns(Self) -> ContactsContract_ContactOptionsColumns
}

///|
pub impl IsContactsContract_ContactOptionsColumns for ContactsContract_ContactOptionsColumns with fn as_contacts_contract_contact_options_columns(
  self,
) {
  self
}

///|
pub extend ContactsContract_ContactOptionsColumns with IsContactsContract_ContactOptionsColumns::{
  as_contacts_contract_contact_options_columns,
}

///|
pub impl @JavaLang.IsObject for ContactsContract_ContactOptionsColumns with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContactsContract_ContactOptionsColumns with @JavaLang.IsObject::{
  as_object,
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.ContactOptionsColumns#CUSTOM_RINGTONE>
pub const ContactsContract_ContactOptionsColumns_CUSTOM_RINGTONE : String = "custom_ringtone"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.ContactOptionsColumns#LAST_TIME_CONTACTED>
pub const ContactsContract_ContactOptionsColumns_LAST_TIME_CONTACTED : String = "last_time_contacted"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.ContactOptionsColumns#PINNED>
pub const ContactsContract_ContactOptionsColumns_PINNED : String = "pinned"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.ContactOptionsColumns#SEND_TO_VOICEMAIL>
pub const ContactsContract_ContactOptionsColumns_SEND_TO_VOICEMAIL : String = "send_to_voicemail"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.ContactOptionsColumns#STARRED>
pub const ContactsContract_ContactOptionsColumns_STARRED : String = "starred"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.ContactOptionsColumns#TIMES_CONTACTED>
pub const ContactsContract_ContactOptionsColumns_TIMES_CONTACTED : String = "times_contacted"

///|
pub fn[T : @JniRuntime.JavaObject] ContactsContract_ContactOptionsColumns::cast(
  obj : T,
) -> ContactsContract_ContactOptionsColumns? {
  @JniRuntime.cast(obj.as_jobject())
}
