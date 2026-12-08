///|
/// Columns from the groups table.
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.GroupsColumns>
/// java: android.provider.Contacts$GroupsColumns
pub struct Contacts_GroupsColumns(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Contacts_GroupsColumns with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Contacts_GroupsColumns with fn from_jobject(
  obj,
) {
  Contacts_GroupsColumns(obj)
}

///|
pub impl @JniRuntime.JavaObject for Contacts_GroupsColumns with fn static_class_name() {
  Some(b"android/provider/Contacts$GroupsColumns")
}

///|
pub impl Eq for Contacts_GroupsColumns with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Contacts_GroupsColumns with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Contacts_GroupsColumns with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Contacts_GroupsColumns with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Contacts_GroupsColumns with Eq::{equal, not_equal}

///|
pub extend Contacts_GroupsColumns with Hash::{hash_combine, hash}

///|
pub extend Contacts_GroupsColumns with Show::{output, to_string}

///|
pub impl @debug.Debug for Contacts_GroupsColumns with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Contacts_GroupsColumns",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Contacts_GroupsColumns with @debug.Debug::{to_repr}

///|
pub(open) trait IsContacts_GroupsColumns {
  fn as_contacts_groups_columns(Self) -> Contacts_GroupsColumns
}

///|
pub impl IsContacts_GroupsColumns for Contacts_GroupsColumns with fn as_contacts_groups_columns(
  self,
) {
  self
}

///|
pub extend Contacts_GroupsColumns with IsContacts_GroupsColumns::{
  as_contacts_groups_columns,
}

///|
pub impl @JavaLang.IsObject for Contacts_GroupsColumns with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Contacts_GroupsColumns with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.GroupsColumns#NAME>
pub const Contacts_GroupsColumns_NAME : String = "name"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.GroupsColumns#NOTES>
pub const Contacts_GroupsColumns_NOTES : String = "notes"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.GroupsColumns#SHOULD_SYNC>
pub const Contacts_GroupsColumns_SHOULD_SYNC : String = "should_sync"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.GroupsColumns#SYSTEM_ID>
pub const Contacts_GroupsColumns_SYSTEM_ID : String = "system_id"

///|
pub fn[T : @JniRuntime.JavaObject] Contacts_GroupsColumns::cast(
  obj : T,
) -> Contacts_GroupsColumns? {
  @JniRuntime.cast(obj.as_jobject())
}
