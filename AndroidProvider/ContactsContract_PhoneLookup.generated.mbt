///|
/// A table that represents the result of looking up a phone number, for example for caller ID.
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.PhoneLookup>
/// java: android.provider.ContactsContract$PhoneLookup
pub struct ContactsContract_PhoneLookup(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContactsContract_PhoneLookup with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_PhoneLookup with fn from_jobject(
  obj,
) {
  ContactsContract_PhoneLookup(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_PhoneLookup with fn static_class_name() {
  Some(b"android/provider/ContactsContract$PhoneLookup")
}

///|
pub impl Eq for ContactsContract_PhoneLookup with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ContactsContract_PhoneLookup with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContactsContract_PhoneLookup with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContactsContract_PhoneLookup with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContactsContract_PhoneLookup with Eq::{equal, not_equal}

///|
pub extend ContactsContract_PhoneLookup with Hash::{hash_combine, hash}

///|
pub extend ContactsContract_PhoneLookup with Show::{output, to_string}

///|
pub impl @debug.Debug for ContactsContract_PhoneLookup with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ContactsContract_PhoneLookup",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContactsContract_PhoneLookup with @debug.Debug::{to_repr}

///|
pub(open) trait IsContactsContract_PhoneLookup {
  fn as_contacts_contract_phone_lookup(Self) -> ContactsContract_PhoneLookup
}

///|
pub impl IsContactsContract_PhoneLookup for ContactsContract_PhoneLookup with fn as_contacts_contract_phone_lookup(
  self,
) {
  self
}

///|
pub extend ContactsContract_PhoneLookup with IsContactsContract_PhoneLookup::{
  as_contacts_contract_phone_lookup,
}

///|
pub impl IsBaseColumns for ContactsContract_PhoneLookup with fn as_base_columns(
  self,
) {
  BaseColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_PhoneLookup with IsBaseColumns::{as_base_columns}

///|
pub impl IsContactsContract_ContactNameColumns for ContactsContract_PhoneLookup with fn as_contacts_contract_contact_name_columns(
  self,
) {
  ContactsContract_ContactNameColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_PhoneLookup with IsContactsContract_ContactNameColumns::{
  as_contacts_contract_contact_name_columns,
}

///|
pub impl IsContactsContract_ContactOptionsColumns for ContactsContract_PhoneLookup with fn as_contacts_contract_contact_options_columns(
  self,
) {
  ContactsContract_ContactOptionsColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_PhoneLookup with IsContactsContract_ContactOptionsColumns::{
  as_contacts_contract_contact_options_columns,
}

///|
pub impl IsContactsContract_ContactsColumns for ContactsContract_PhoneLookup with fn as_contacts_contract_contacts_columns(
  self,
) {
  ContactsContract_ContactsColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_PhoneLookup with IsContactsContract_ContactsColumns::{
  as_contacts_contract_contacts_columns,
}

///|
pub impl IsContactsContract_PhoneLookupColumns for ContactsContract_PhoneLookup with fn as_contacts_contract_phone_lookup_columns(
  self,
) {
  ContactsContract_PhoneLookupColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_PhoneLookup with IsContactsContract_PhoneLookupColumns::{
  as_contacts_contract_phone_lookup_columns,
}

///|
pub impl @JavaLang.IsObject for ContactsContract_PhoneLookup with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContactsContract_PhoneLookup with @JavaLang.IsObject::{as_object}

///|
let f_contacts_contract_phone_lookup__content_filter_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/ContactsContract$PhoneLookup", b"CONTENT_FILTER_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.PhoneLookup#CONTENT_FILTER_URI>
pub fn ContactsContract_PhoneLookup::get_content_filter_uri() -> @AndroidNet.Uri? {
  match f_contacts_contract_phone_lookup__content_filter_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let f_contacts_contract_phone_lookup__enterprise_content_filter_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/ContactsContract$PhoneLookup", b"ENTERPRISE_CONTENT_FILTER_URI",
  b"Landroid/net/Uri;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.PhoneLookup#ENTERPRISE_CONTENT_FILTER_URI>
pub fn ContactsContract_PhoneLookup::get_enterprise_content_filter_uri() -> @AndroidNet.Uri? {
  match
    f_contacts_contract_phone_lookup__enterprise_content_filter_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.PhoneLookup#QUERY_PARAMETER_SIP_ADDRESS>
pub const ContactsContract_PhoneLookup_QUERY_PARAMETER_SIP_ADDRESS : String = "sip"

///|
pub fn[T : @JniRuntime.JavaObject] ContactsContract_PhoneLookup::cast(
  obj : T,
) -> ContactsContract_PhoneLookup? {
  @JniRuntime.cast(obj.as_jobject())
}
