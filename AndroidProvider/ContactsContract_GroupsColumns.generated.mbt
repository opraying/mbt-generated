///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.GroupsColumns>
/// java: android.provider.ContactsContract$GroupsColumns
pub struct ContactsContract_GroupsColumns(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContactsContract_GroupsColumns with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_GroupsColumns with fn from_jobject(
  obj,
) {
  ContactsContract_GroupsColumns(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_GroupsColumns with fn static_class_name() {
  Some(b"android/provider/ContactsContract$GroupsColumns")
}

///|
pub impl Eq for ContactsContract_GroupsColumns with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ContactsContract_GroupsColumns with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContactsContract_GroupsColumns with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContactsContract_GroupsColumns with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContactsContract_GroupsColumns with Eq::{equal, not_equal}

///|
pub extend ContactsContract_GroupsColumns with Hash::{hash_combine, hash}

///|
pub extend ContactsContract_GroupsColumns with Show::{output, to_string}

///|
pub impl @debug.Debug for ContactsContract_GroupsColumns with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ContactsContract_GroupsColumns",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContactsContract_GroupsColumns with @debug.Debug::{to_repr}

///|
pub(open) trait IsContactsContract_GroupsColumns {
  fn as_contacts_contract_groups_columns(Self) -> ContactsContract_GroupsColumns
}

///|
pub impl IsContactsContract_GroupsColumns for ContactsContract_GroupsColumns with fn as_contacts_contract_groups_columns(
  self,
) {
  self
}

///|
pub extend ContactsContract_GroupsColumns with IsContactsContract_GroupsColumns::{
  as_contacts_contract_groups_columns,
}

///|
pub impl @JavaLang.IsObject for ContactsContract_GroupsColumns with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContactsContract_GroupsColumns with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.GroupsColumns#AUTO_ADD>
pub const ContactsContract_GroupsColumns_AUTO_ADD : String = "auto_add"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.GroupsColumns#DATA_SET>
pub const ContactsContract_GroupsColumns_DATA_SET : String = "data_set"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.GroupsColumns#DELETED>
pub const ContactsContract_GroupsColumns_DELETED : String = "deleted"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.GroupsColumns#FAVORITES>
pub const ContactsContract_GroupsColumns_FAVORITES : String = "favorites"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.GroupsColumns#GROUP_IS_READ_ONLY>
pub const ContactsContract_GroupsColumns_GROUP_IS_READ_ONLY : String = "group_is_read_only"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.GroupsColumns#GROUP_VISIBLE>
pub const ContactsContract_GroupsColumns_GROUP_VISIBLE : String = "group_visible"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.GroupsColumns#NOTES>
pub const ContactsContract_GroupsColumns_NOTES : String = "notes"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.GroupsColumns#RES_PACKAGE>
pub const ContactsContract_GroupsColumns_RES_PACKAGE : String = "res_package"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.GroupsColumns#SHOULD_SYNC>
pub const ContactsContract_GroupsColumns_SHOULD_SYNC : String = "should_sync"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.GroupsColumns#SUMMARY_COUNT>
pub const ContactsContract_GroupsColumns_SUMMARY_COUNT : String = "summ_count"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.GroupsColumns#SUMMARY_WITH_PHONES>
pub const ContactsContract_GroupsColumns_SUMMARY_WITH_PHONES : String = "summ_phones"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.GroupsColumns#SYSTEM_ID>
pub const ContactsContract_GroupsColumns_SYSTEM_ID : String = "system_id"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.GroupsColumns#TITLE>
pub const ContactsContract_GroupsColumns_TITLE : String = "title"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.GroupsColumns#TITLE_RES>
pub const ContactsContract_GroupsColumns_TITLE_RES : String = "title_res"

///|
pub fn[T : @JniRuntime.JavaObject] ContactsContract_GroupsColumns::cast(
  obj : T,
) -> ContactsContract_GroupsColumns? {
  @JniRuntime.cast(obj.as_jobject())
}
