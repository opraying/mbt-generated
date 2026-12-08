///|
/// Columns from the Organizations table that other columns join into themselves.
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.OrganizationColumns>
/// java: android.provider.Contacts$OrganizationColumns
pub struct Contacts_OrganizationColumns(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Contacts_OrganizationColumns with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Contacts_OrganizationColumns with fn from_jobject(
  obj,
) {
  Contacts_OrganizationColumns(obj)
}

///|
pub impl @JniRuntime.JavaObject for Contacts_OrganizationColumns with fn static_class_name() {
  Some(b"android/provider/Contacts$OrganizationColumns")
}

///|
pub impl Eq for Contacts_OrganizationColumns with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Contacts_OrganizationColumns with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Contacts_OrganizationColumns with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Contacts_OrganizationColumns with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Contacts_OrganizationColumns with Eq::{equal, not_equal}

///|
pub extend Contacts_OrganizationColumns with Hash::{hash_combine, hash}

///|
pub extend Contacts_OrganizationColumns with Show::{output, to_string}

///|
pub impl @debug.Debug for Contacts_OrganizationColumns with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Contacts_OrganizationColumns",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Contacts_OrganizationColumns with @debug.Debug::{to_repr}

///|
pub(open) trait IsContacts_OrganizationColumns {
  fn as_contacts_organization_columns(Self) -> Contacts_OrganizationColumns
}

///|
pub impl IsContacts_OrganizationColumns for Contacts_OrganizationColumns with fn as_contacts_organization_columns(
  self,
) {
  self
}

///|
pub extend Contacts_OrganizationColumns with IsContacts_OrganizationColumns::{
  as_contacts_organization_columns,
}

///|
pub impl @JavaLang.IsObject for Contacts_OrganizationColumns with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Contacts_OrganizationColumns with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.OrganizationColumns#COMPANY>
pub const Contacts_OrganizationColumns_COMPANY : String = "company"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.OrganizationColumns#ISPRIMARY>
pub const Contacts_OrganizationColumns_ISPRIMARY : String = "isprimary"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.OrganizationColumns#LABEL>
pub const Contacts_OrganizationColumns_LABEL : String = "label"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.OrganizationColumns#PERSON_ID>
pub const Contacts_OrganizationColumns_PERSON_ID : String = "person"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.OrganizationColumns#TITLE>
pub const Contacts_OrganizationColumns_TITLE : String = "title"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.OrganizationColumns#TYPE>
pub const Contacts_OrganizationColumns_TYPE : String = "type"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.OrganizationColumns#TYPE_CUSTOM>
pub const Contacts_OrganizationColumns_TYPE_CUSTOM : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.OrganizationColumns#TYPE_OTHER>
pub const Contacts_OrganizationColumns_TYPE_OTHER : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.OrganizationColumns#TYPE_WORK>
pub const Contacts_OrganizationColumns_TYPE_WORK : Int32 = 1

///|
pub fn[T : @JniRuntime.JavaObject] Contacts_OrganizationColumns::cast(
  obj : T,
) -> Contacts_OrganizationColumns? {
  @JniRuntime.cast(obj.as_jobject())
}
