///|
/// A sub directory of a single person that contains all of their Phones.
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.People.Phones>
/// java: android.provider.Contacts$People$Phones
pub struct Contacts_People_Phones(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Contacts_People_Phones with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Contacts_People_Phones with fn from_jobject(
  obj,
) {
  Contacts_People_Phones(obj)
}

///|
pub impl @JniRuntime.JavaObject for Contacts_People_Phones with fn static_class_name() {
  Some(b"android/provider/Contacts$People$Phones")
}

///|
pub impl Eq for Contacts_People_Phones with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Contacts_People_Phones with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Contacts_People_Phones with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Contacts_People_Phones with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Contacts_People_Phones with Eq::{equal, not_equal}

///|
pub extend Contacts_People_Phones with Hash::{hash_combine, hash}

///|
pub extend Contacts_People_Phones with Show::{output, to_string}

///|
pub impl @debug.Debug for Contacts_People_Phones with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Contacts_People_Phones",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Contacts_People_Phones with @debug.Debug::{to_repr}

///|
pub(open) trait IsContacts_People_Phones {
  fn as_contacts_people_phones(Self) -> Contacts_People_Phones
}

///|
pub impl IsContacts_People_Phones for Contacts_People_Phones with fn as_contacts_people_phones(
  self,
) {
  self
}

///|
pub extend Contacts_People_Phones with IsContacts_People_Phones::{
  as_contacts_people_phones,
}

///|
pub impl IsBaseColumns for Contacts_People_Phones with fn as_base_columns(self) {
  BaseColumns::from_jobject(self.0)
}

///|
pub extend Contacts_People_Phones with IsBaseColumns::{as_base_columns}

///|
pub impl IsContacts_PeopleColumns for Contacts_People_Phones with fn as_contacts_people_columns(
  self,
) {
  Contacts_PeopleColumns::from_jobject(self.0)
}

///|
pub extend Contacts_People_Phones with IsContacts_PeopleColumns::{
  as_contacts_people_columns,
}

///|
pub impl IsContacts_PhonesColumns for Contacts_People_Phones with fn as_contacts_phones_columns(
  self,
) {
  Contacts_PhonesColumns::from_jobject(self.0)
}

///|
pub extend Contacts_People_Phones with IsContacts_PhonesColumns::{
  as_contacts_phones_columns,
}

///|
pub impl @JavaLang.IsObject for Contacts_People_Phones with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Contacts_People_Phones with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.People.Phones#CONTENT_DIRECTORY>
pub const Contacts_People_Phones_CONTENT_DIRECTORY : String = "phones"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.People.Phones#DEFAULT_SORT_ORDER>
pub const Contacts_People_Phones_DEFAULT_SORT_ORDER : String = "number ASC"

///|
pub fn[T : @JniRuntime.JavaObject] Contacts_People_Phones::cast(
  obj : T,
) -> Contacts_People_Phones? {
  @JniRuntime.cast(obj.as_jobject())
}
