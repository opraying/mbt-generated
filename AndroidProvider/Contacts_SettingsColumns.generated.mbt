///|
/// Columns from the Settings table that other columns join into themselves.
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.SettingsColumns>
/// java: android.provider.Contacts$SettingsColumns
pub struct Contacts_SettingsColumns(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Contacts_SettingsColumns with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Contacts_SettingsColumns with fn from_jobject(
  obj,
) {
  Contacts_SettingsColumns(obj)
}

///|
pub impl @JniRuntime.JavaObject for Contacts_SettingsColumns with fn static_class_name() {
  Some(b"android/provider/Contacts$SettingsColumns")
}

///|
pub impl Eq for Contacts_SettingsColumns with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Contacts_SettingsColumns with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Contacts_SettingsColumns with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Contacts_SettingsColumns with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Contacts_SettingsColumns with Eq::{equal, not_equal}

///|
pub extend Contacts_SettingsColumns with Hash::{hash_combine, hash}

///|
pub extend Contacts_SettingsColumns with Show::{output, to_string}

///|
pub impl @debug.Debug for Contacts_SettingsColumns with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Contacts_SettingsColumns",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Contacts_SettingsColumns with @debug.Debug::{to_repr}

///|
pub(open) trait IsContacts_SettingsColumns {
  fn as_contacts_settings_columns(Self) -> Contacts_SettingsColumns
}

///|
pub impl IsContacts_SettingsColumns for Contacts_SettingsColumns with fn as_contacts_settings_columns(
  self,
) {
  self
}

///|
pub extend Contacts_SettingsColumns with IsContacts_SettingsColumns::{
  as_contacts_settings_columns,
}

///|
pub impl @JavaLang.IsObject for Contacts_SettingsColumns with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Contacts_SettingsColumns with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.SettingsColumns#KEY>
pub const Contacts_SettingsColumns_KEY : String = "key"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.SettingsColumns#VALUE>
pub const Contacts_SettingsColumns_VALUE : String = "value"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.SettingsColumns#_SYNC_ACCOUNT>
pub const Contacts_SettingsColumns__SYNC_ACCOUNT : String = "_sync_account"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.SettingsColumns#_SYNC_ACCOUNT_TYPE>
pub const Contacts_SettingsColumns__SYNC_ACCOUNT_TYPE : String = "_sync_account_type"

///|
pub fn[T : @JniRuntime.JavaObject] Contacts_SettingsColumns::cast(
  obj : T,
) -> Contacts_SettingsColumns? {
  @JniRuntime.cast(obj.as_jobject())
}
