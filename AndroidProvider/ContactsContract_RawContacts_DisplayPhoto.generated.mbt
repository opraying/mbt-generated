///|
/// A sub-directory of a single raw contact that represents its primary display photo.
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.RawContacts.DisplayPhoto>
/// java: android.provider.ContactsContract$RawContacts$DisplayPhoto
pub struct ContactsContract_RawContacts_DisplayPhoto(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContactsContract_RawContacts_DisplayPhoto with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_RawContacts_DisplayPhoto with fn from_jobject(
  obj,
) {
  ContactsContract_RawContacts_DisplayPhoto(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_RawContacts_DisplayPhoto with fn static_class_name() {
  Some(b"android/provider/ContactsContract$RawContacts$DisplayPhoto")
}

///|
pub impl Eq for ContactsContract_RawContacts_DisplayPhoto with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ContactsContract_RawContacts_DisplayPhoto with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContactsContract_RawContacts_DisplayPhoto with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContactsContract_RawContacts_DisplayPhoto with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContactsContract_RawContacts_DisplayPhoto with Eq::{equal, not_equal}

///|
pub extend ContactsContract_RawContacts_DisplayPhoto with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ContactsContract_RawContacts_DisplayPhoto with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ContactsContract_RawContacts_DisplayPhoto with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ContactsContract_RawContacts_DisplayPhoto",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContactsContract_RawContacts_DisplayPhoto with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsContactsContract_RawContacts_DisplayPhoto {
  fn as_contacts_contract_raw_contacts_display_photo(Self) -> ContactsContract_RawContacts_DisplayPhoto
}

///|
pub impl IsContactsContract_RawContacts_DisplayPhoto for ContactsContract_RawContacts_DisplayPhoto with fn as_contacts_contract_raw_contacts_display_photo(
  self,
) {
  self
}

///|
pub extend ContactsContract_RawContacts_DisplayPhoto with IsContactsContract_RawContacts_DisplayPhoto::{
  as_contacts_contract_raw_contacts_display_photo,
}

///|
pub impl @JavaLang.IsObject for ContactsContract_RawContacts_DisplayPhoto with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContactsContract_RawContacts_DisplayPhoto with @JavaLang.IsObject::{
  as_object,
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.RawContacts.DisplayPhoto#CONTENT_DIRECTORY>
pub const ContactsContract_RawContacts_DisplayPhoto_CONTENT_DIRECTORY : String = "display_photo"

///|
pub fn[T : @JniRuntime.JavaObject] ContactsContract_RawContacts_DisplayPhoto::cast(
  obj : T,
) -> ContactsContract_RawContacts_DisplayPhoto? {
  @JniRuntime.cast(obj.as_jobject())
}
