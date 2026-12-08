///|
/// Columns from the ContactMethods table that other tables join into themseleves.
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.ContactMethodsColumns>
/// java: android.provider.Contacts$ContactMethodsColumns
pub struct Contacts_ContactMethodsColumns(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Contacts_ContactMethodsColumns with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Contacts_ContactMethodsColumns with fn from_jobject(
  obj,
) {
  Contacts_ContactMethodsColumns(obj)
}

///|
pub impl @JniRuntime.JavaObject for Contacts_ContactMethodsColumns with fn static_class_name() {
  Some(b"android/provider/Contacts$ContactMethodsColumns")
}

///|
pub impl Eq for Contacts_ContactMethodsColumns with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Contacts_ContactMethodsColumns with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Contacts_ContactMethodsColumns with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Contacts_ContactMethodsColumns with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Contacts_ContactMethodsColumns with Eq::{equal, not_equal}

///|
pub extend Contacts_ContactMethodsColumns with Hash::{hash_combine, hash}

///|
pub extend Contacts_ContactMethodsColumns with Show::{output, to_string}

///|
pub impl @debug.Debug for Contacts_ContactMethodsColumns with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Contacts_ContactMethodsColumns",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Contacts_ContactMethodsColumns with @debug.Debug::{to_repr}

///|
pub(open) trait IsContacts_ContactMethodsColumns {
  fn as_contacts_contact_methods_columns(Self) -> Contacts_ContactMethodsColumns
}

///|
pub impl IsContacts_ContactMethodsColumns for Contacts_ContactMethodsColumns with fn as_contacts_contact_methods_columns(
  self,
) {
  self
}

///|
pub extend Contacts_ContactMethodsColumns with IsContacts_ContactMethodsColumns::{
  as_contacts_contact_methods_columns,
}

///|
pub impl @JavaLang.IsObject for Contacts_ContactMethodsColumns with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Contacts_ContactMethodsColumns with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.ContactMethodsColumns#AUX_DATA>
pub const Contacts_ContactMethodsColumns_AUX_DATA : String = "aux_data"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.ContactMethodsColumns#DATA>
pub const Contacts_ContactMethodsColumns_DATA : String = "data"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.ContactMethodsColumns#ISPRIMARY>
pub const Contacts_ContactMethodsColumns_ISPRIMARY : String = "isprimary"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.ContactMethodsColumns#KIND>
pub const Contacts_ContactMethodsColumns_KIND : String = "kind"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.ContactMethodsColumns#LABEL>
pub const Contacts_ContactMethodsColumns_LABEL : String = "label"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.ContactMethodsColumns#TYPE>
pub const Contacts_ContactMethodsColumns_TYPE : String = "type"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.ContactMethodsColumns#TYPE_CUSTOM>
pub const Contacts_ContactMethodsColumns_TYPE_CUSTOM : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.ContactMethodsColumns#TYPE_HOME>
pub const Contacts_ContactMethodsColumns_TYPE_HOME : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.ContactMethodsColumns#TYPE_OTHER>
pub const Contacts_ContactMethodsColumns_TYPE_OTHER : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.ContactMethodsColumns#TYPE_WORK>
pub const Contacts_ContactMethodsColumns_TYPE_WORK : Int32 = 2

///|
pub fn[T : @JniRuntime.JavaObject] Contacts_ContactMethodsColumns::cast(
  obj : T,
) -> Contacts_ContactMethodsColumns? {
  @JniRuntime.cast(obj.as_jobject())
}
