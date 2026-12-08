///|
/// The extensions for a person
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.People.Extensions>
/// java: android.provider.Contacts$People$Extensions
pub struct Contacts_People_Extensions(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Contacts_People_Extensions with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Contacts_People_Extensions with fn from_jobject(
  obj,
) {
  Contacts_People_Extensions(obj)
}

///|
pub impl @JniRuntime.JavaObject for Contacts_People_Extensions with fn static_class_name() {
  Some(b"android/provider/Contacts$People$Extensions")
}

///|
pub impl Eq for Contacts_People_Extensions with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Contacts_People_Extensions with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Contacts_People_Extensions with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Contacts_People_Extensions with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Contacts_People_Extensions with Eq::{equal, not_equal}

///|
pub extend Contacts_People_Extensions with Hash::{hash_combine, hash}

///|
pub extend Contacts_People_Extensions with Show::{output, to_string}

///|
pub impl @debug.Debug for Contacts_People_Extensions with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Contacts_People_Extensions",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Contacts_People_Extensions with @debug.Debug::{to_repr}

///|
pub(open) trait IsContacts_People_Extensions {
  fn as_contacts_people_extensions(Self) -> Contacts_People_Extensions
}

///|
pub impl IsContacts_People_Extensions for Contacts_People_Extensions with fn as_contacts_people_extensions(
  self,
) {
  self
}

///|
pub extend Contacts_People_Extensions with IsContacts_People_Extensions::{
  as_contacts_people_extensions,
}

///|
pub impl IsBaseColumns for Contacts_People_Extensions with fn as_base_columns(
  self,
) {
  BaseColumns::from_jobject(self.0)
}

///|
pub extend Contacts_People_Extensions with IsBaseColumns::{as_base_columns}

///|
pub impl IsContacts_ExtensionsColumns for Contacts_People_Extensions with fn as_contacts_extensions_columns(
  self,
) {
  Contacts_ExtensionsColumns::from_jobject(self.0)
}

///|
pub extend Contacts_People_Extensions with IsContacts_ExtensionsColumns::{
  as_contacts_extensions_columns,
}

///|
pub impl @JavaLang.IsObject for Contacts_People_Extensions with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Contacts_People_Extensions with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.People.Extensions#CONTENT_DIRECTORY>
pub const Contacts_People_Extensions_CONTENT_DIRECTORY : String = "extensions"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.People.Extensions#DEFAULT_SORT_ORDER>
pub const Contacts_People_Extensions_DEFAULT_SORT_ORDER : String = "name ASC"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.People.Extensions#PERSON_ID>
pub const Contacts_People_Extensions_PERSON_ID : String = "person"

///|
pub fn[T : @JniRuntime.JavaObject] Contacts_People_Extensions::cast(
  obj : T,
) -> Contacts_People_Extensions? {
  @JniRuntime.cast(obj.as_jobject())
}
