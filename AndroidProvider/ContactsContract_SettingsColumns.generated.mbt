///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.SettingsColumns>
/// java: android.provider.ContactsContract$SettingsColumns
pub struct ContactsContract_SettingsColumns(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContactsContract_SettingsColumns with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_SettingsColumns with fn from_jobject(
  obj,
) {
  ContactsContract_SettingsColumns(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_SettingsColumns with fn static_class_name() {
  Some(b"android/provider/ContactsContract$SettingsColumns")
}

///|
pub impl Eq for ContactsContract_SettingsColumns with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ContactsContract_SettingsColumns with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContactsContract_SettingsColumns with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContactsContract_SettingsColumns with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContactsContract_SettingsColumns with Eq::{equal, not_equal}

///|
pub extend ContactsContract_SettingsColumns with Hash::{hash_combine, hash}

///|
pub extend ContactsContract_SettingsColumns with Show::{output, to_string}

///|
pub impl @debug.Debug for ContactsContract_SettingsColumns with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ContactsContract_SettingsColumns",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContactsContract_SettingsColumns with @debug.Debug::{to_repr}

///|
pub(open) trait IsContactsContract_SettingsColumns {
  fn as_contacts_contract_settings_columns(Self) -> ContactsContract_SettingsColumns
}

///|
pub impl IsContactsContract_SettingsColumns for ContactsContract_SettingsColumns with fn as_contacts_contract_settings_columns(
  self,
) {
  self
}

///|
pub extend ContactsContract_SettingsColumns with IsContactsContract_SettingsColumns::{
  as_contacts_contract_settings_columns,
}

///|
pub impl @JavaLang.IsObject for ContactsContract_SettingsColumns with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContactsContract_SettingsColumns with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.SettingsColumns#ACCOUNT_NAME>
pub const ContactsContract_SettingsColumns_ACCOUNT_NAME : String = "account_name"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.SettingsColumns#ACCOUNT_TYPE>
pub const ContactsContract_SettingsColumns_ACCOUNT_TYPE : String = "account_type"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.SettingsColumns#ANY_UNSYNCED>
pub const ContactsContract_SettingsColumns_ANY_UNSYNCED : String = "any_unsynced"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.SettingsColumns#DATA_SET>
pub const ContactsContract_SettingsColumns_DATA_SET : String = "data_set"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.SettingsColumns#SHOULD_SYNC>
pub const ContactsContract_SettingsColumns_SHOULD_SYNC : String = "should_sync"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.SettingsColumns#UNGROUPED_COUNT>
pub const ContactsContract_SettingsColumns_UNGROUPED_COUNT : String = "summ_count"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.SettingsColumns#UNGROUPED_VISIBLE>
pub const ContactsContract_SettingsColumns_UNGROUPED_VISIBLE : String = "ungrouped_visible"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.SettingsColumns#UNGROUPED_WITH_PHONES>
pub const ContactsContract_SettingsColumns_UNGROUPED_WITH_PHONES : String = "summ_phones"

///|
pub fn[T : @JniRuntime.JavaObject] ContactsContract_SettingsColumns::cast(
  obj : T,
) -> ContactsContract_SettingsColumns? {
  @JniRuntime.cast(obj.as_jobject())
}
