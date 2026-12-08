///|
/// A subdirectory of a single person that contains all of their ContactMethods.
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.People.ContactMethods>
/// java: android.provider.Contacts$People$ContactMethods
pub struct Contacts_People_ContactMethods(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Contacts_People_ContactMethods with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Contacts_People_ContactMethods with fn from_jobject(
  obj,
) {
  Contacts_People_ContactMethods(obj)
}

///|
pub impl @JniRuntime.JavaObject for Contacts_People_ContactMethods with fn static_class_name() {
  Some(b"android/provider/Contacts$People$ContactMethods")
}

///|
pub impl Eq for Contacts_People_ContactMethods with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Contacts_People_ContactMethods with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Contacts_People_ContactMethods with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Contacts_People_ContactMethods with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Contacts_People_ContactMethods with Eq::{equal, not_equal}

///|
pub extend Contacts_People_ContactMethods with Hash::{hash_combine, hash}

///|
pub extend Contacts_People_ContactMethods with Show::{output, to_string}

///|
pub impl @debug.Debug for Contacts_People_ContactMethods with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Contacts_People_ContactMethods",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Contacts_People_ContactMethods with @debug.Debug::{to_repr}

///|
pub(open) trait IsContacts_People_ContactMethods {
  fn as_contacts_people_contact_methods(Self) -> Contacts_People_ContactMethods
}

///|
pub impl IsContacts_People_ContactMethods for Contacts_People_ContactMethods with fn as_contacts_people_contact_methods(
  self,
) {
  self
}

///|
pub extend Contacts_People_ContactMethods with IsContacts_People_ContactMethods::{
  as_contacts_people_contact_methods,
}

///|
pub impl IsBaseColumns for Contacts_People_ContactMethods with fn as_base_columns(
  self,
) {
  BaseColumns::from_jobject(self.0)
}

///|
pub extend Contacts_People_ContactMethods with IsBaseColumns::{as_base_columns}

///|
pub impl IsContacts_ContactMethodsColumns for Contacts_People_ContactMethods with fn as_contacts_contact_methods_columns(
  self,
) {
  Contacts_ContactMethodsColumns::from_jobject(self.0)
}

///|
pub extend Contacts_People_ContactMethods with IsContacts_ContactMethodsColumns::{
  as_contacts_contact_methods_columns,
}

///|
pub impl IsContacts_PeopleColumns for Contacts_People_ContactMethods with fn as_contacts_people_columns(
  self,
) {
  Contacts_PeopleColumns::from_jobject(self.0)
}

///|
pub extend Contacts_People_ContactMethods with IsContacts_PeopleColumns::{
  as_contacts_people_columns,
}

///|
pub impl @JavaLang.IsObject for Contacts_People_ContactMethods with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Contacts_People_ContactMethods with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.People.ContactMethods#CONTENT_DIRECTORY>
pub const Contacts_People_ContactMethods_CONTENT_DIRECTORY : String = "contact_methods"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.People.ContactMethods#DEFAULT_SORT_ORDER>
pub const Contacts_People_ContactMethods_DEFAULT_SORT_ORDER : String = "data ASC"

///|
pub fn[T : @JniRuntime.JavaObject] Contacts_People_ContactMethods::cast(
  obj : T,
) -> Contacts_People_ContactMethods? {
  @JniRuntime.cast(obj.as_jobject())
}
