///|
/// Constants for the deleted contact table.
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.DeletedContacts>
/// java: android.provider.ContactsContract$DeletedContacts
pub struct ContactsContract_DeletedContacts(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContactsContract_DeletedContacts with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_DeletedContacts with fn from_jobject(
  obj,
) {
  ContactsContract_DeletedContacts(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_DeletedContacts with fn static_class_name() {
  Some(b"android/provider/ContactsContract$DeletedContacts")
}

///|
pub impl Eq for ContactsContract_DeletedContacts with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ContactsContract_DeletedContacts with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContactsContract_DeletedContacts with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContactsContract_DeletedContacts with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContactsContract_DeletedContacts with Eq::{equal, not_equal}

///|
pub extend ContactsContract_DeletedContacts with Hash::{hash_combine, hash}

///|
pub extend ContactsContract_DeletedContacts with Show::{output, to_string}

///|
pub impl @debug.Debug for ContactsContract_DeletedContacts with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ContactsContract_DeletedContacts",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContactsContract_DeletedContacts with @debug.Debug::{to_repr}

///|
pub(open) trait IsContactsContract_DeletedContacts {
  fn as_contacts_contract_deleted_contacts(Self) -> ContactsContract_DeletedContacts
}

///|
pub impl IsContactsContract_DeletedContacts for ContactsContract_DeletedContacts with fn as_contacts_contract_deleted_contacts(
  self,
) {
  self
}

///|
pub extend ContactsContract_DeletedContacts with IsContactsContract_DeletedContacts::{
  as_contacts_contract_deleted_contacts,
}

///|
pub impl IsContactsContract_DeletedContactsColumns for ContactsContract_DeletedContacts with fn as_contacts_contract_deleted_contacts_columns(
  self,
) {
  ContactsContract_DeletedContactsColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_DeletedContacts with IsContactsContract_DeletedContactsColumns::{
  as_contacts_contract_deleted_contacts_columns,
}

///|
pub impl @JavaLang.IsObject for ContactsContract_DeletedContacts with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContactsContract_DeletedContacts with @JavaLang.IsObject::{as_object}

///|
let f_contacts_contract_deleted_contacts__content_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/ContactsContract$DeletedContacts", b"CONTENT_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.DeletedContacts#CONTENT_URI>
pub fn ContactsContract_DeletedContacts::get_content_uri() -> @AndroidNet.Uri? {
  match f_contacts_contract_deleted_contacts__content_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.DeletedContacts#DAYS_KEPT_MILLISECONDS>
pub const ContactsContract_DeletedContacts_DAYS_KEPT_MILLISECONDS : Int64 = 2592000000L

///|
pub fn[T : @JniRuntime.JavaObject] ContactsContract_DeletedContacts::cast(
  obj : T,
) -> ContactsContract_DeletedContacts? {
  @JniRuntime.cast(obj.as_jobject())
}
