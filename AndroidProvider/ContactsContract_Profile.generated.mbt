///|
/// Constants for the user's profile data, which is represented as a single contact on the device that represents the user.
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Profile>
/// java: android.provider.ContactsContract$Profile
pub struct ContactsContract_Profile(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContactsContract_Profile with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_Profile with fn from_jobject(
  obj,
) {
  ContactsContract_Profile(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_Profile with fn static_class_name() {
  Some(b"android/provider/ContactsContract$Profile")
}

///|
pub impl Eq for ContactsContract_Profile with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ContactsContract_Profile with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContactsContract_Profile with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContactsContract_Profile with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContactsContract_Profile with Eq::{equal, not_equal}

///|
pub extend ContactsContract_Profile with Hash::{hash_combine, hash}

///|
pub extend ContactsContract_Profile with Show::{output, to_string}

///|
pub impl @debug.Debug for ContactsContract_Profile with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ContactsContract_Profile",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContactsContract_Profile with @debug.Debug::{to_repr}

///|
pub(open) trait IsContactsContract_Profile {
  fn as_contacts_contract_profile(Self) -> ContactsContract_Profile
}

///|
pub impl IsContactsContract_Profile for ContactsContract_Profile with fn as_contacts_contract_profile(
  self,
) {
  self
}

///|
pub extend ContactsContract_Profile with IsContactsContract_Profile::{
  as_contacts_contract_profile,
}

///|
pub impl IsBaseColumns for ContactsContract_Profile with fn as_base_columns(
  self,
) {
  BaseColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_Profile with IsBaseColumns::{as_base_columns}

///|
pub impl IsContactsContract_ContactNameColumns for ContactsContract_Profile with fn as_contacts_contract_contact_name_columns(
  self,
) {
  ContactsContract_ContactNameColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_Profile with IsContactsContract_ContactNameColumns::{
  as_contacts_contract_contact_name_columns,
}

///|
pub impl IsContactsContract_ContactOptionsColumns for ContactsContract_Profile with fn as_contacts_contract_contact_options_columns(
  self,
) {
  ContactsContract_ContactOptionsColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_Profile with IsContactsContract_ContactOptionsColumns::{
  as_contacts_contract_contact_options_columns,
}

///|
pub impl IsContactsContract_ContactStatusColumns for ContactsContract_Profile with fn as_contacts_contract_contact_status_columns(
  self,
) {
  ContactsContract_ContactStatusColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_Profile with IsContactsContract_ContactStatusColumns::{
  as_contacts_contract_contact_status_columns,
}

///|
pub impl IsContactsContract_ContactsColumns for ContactsContract_Profile with fn as_contacts_contract_contacts_columns(
  self,
) {
  ContactsContract_ContactsColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_Profile with IsContactsContract_ContactsColumns::{
  as_contacts_contract_contacts_columns,
}

///|
pub impl @JavaLang.IsObject for ContactsContract_Profile with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContactsContract_Profile with @JavaLang.IsObject::{as_object}

///|
let f_contacts_contract_profile__content_raw_contacts_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/ContactsContract$Profile", b"CONTENT_RAW_CONTACTS_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Profile#CONTENT_RAW_CONTACTS_URI>
pub fn ContactsContract_Profile::get_content_raw_contacts_uri() -> @AndroidNet.Uri? {
  match f_contacts_contract_profile__content_raw_contacts_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let f_contacts_contract_profile__content_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/ContactsContract$Profile", b"CONTENT_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Profile#CONTENT_URI>
pub fn ContactsContract_Profile::get_content_uri() -> @AndroidNet.Uri? {
  match f_contacts_contract_profile__content_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let f_contacts_contract_profile__content_vcard_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/ContactsContract$Profile", b"CONTENT_VCARD_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Profile#CONTENT_VCARD_URI>
pub fn ContactsContract_Profile::get_content_vcard_uri() -> @AndroidNet.Uri? {
  match f_contacts_contract_profile__content_vcard_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Profile#MIN_ID>
pub const ContactsContract_Profile_MIN_ID : Int64 = 9223372034707292160L

///|
pub fn[T : @JniRuntime.JavaObject] ContactsContract_Profile::cast(
  obj : T,
) -> ContactsContract_Profile? {
  @JniRuntime.cast(obj.as_jobject())
}
