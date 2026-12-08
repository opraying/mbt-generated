///|
/// Columns that appear when each row of a table belongs to a specific account, including sync information that an account may need.
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.SyncColumns>
/// java: android.provider.ContactsContract$SyncColumns
pub struct ContactsContract_SyncColumns(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContactsContract_SyncColumns with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_SyncColumns with fn from_jobject(
  obj,
) {
  ContactsContract_SyncColumns(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_SyncColumns with fn static_class_name() {
  Some(b"android/provider/ContactsContract$SyncColumns")
}

///|
pub impl Eq for ContactsContract_SyncColumns with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ContactsContract_SyncColumns with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContactsContract_SyncColumns with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContactsContract_SyncColumns with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContactsContract_SyncColumns with Eq::{equal, not_equal}

///|
pub extend ContactsContract_SyncColumns with Hash::{hash_combine, hash}

///|
pub extend ContactsContract_SyncColumns with Show::{output, to_string}

///|
pub impl @debug.Debug for ContactsContract_SyncColumns with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ContactsContract_SyncColumns",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContactsContract_SyncColumns with @debug.Debug::{to_repr}

///|
pub(open) trait IsContactsContract_SyncColumns {
  fn as_contacts_contract_sync_columns(Self) -> ContactsContract_SyncColumns
}

///|
pub impl IsContactsContract_SyncColumns for ContactsContract_SyncColumns with fn as_contacts_contract_sync_columns(
  self,
) {
  self
}

///|
pub extend ContactsContract_SyncColumns with IsContactsContract_SyncColumns::{
  as_contacts_contract_sync_columns,
}

///|
pub impl IsContactsContract_BaseSyncColumns for ContactsContract_SyncColumns with fn as_contacts_contract_base_sync_columns(
  self,
) {
  ContactsContract_BaseSyncColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_SyncColumns with IsContactsContract_BaseSyncColumns::{
  as_contacts_contract_base_sync_columns,
}

///|
pub impl @JavaLang.IsObject for ContactsContract_SyncColumns with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContactsContract_SyncColumns with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.SyncColumns#ACCOUNT_NAME>
pub const ContactsContract_SyncColumns_ACCOUNT_NAME : String = "account_name"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.SyncColumns#ACCOUNT_TYPE>
pub const ContactsContract_SyncColumns_ACCOUNT_TYPE : String = "account_type"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.SyncColumns#DIRTY>
pub const ContactsContract_SyncColumns_DIRTY : String = "dirty"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.SyncColumns#SOURCE_ID>
pub const ContactsContract_SyncColumns_SOURCE_ID : String = "sourceid"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.SyncColumns#VERSION>
pub const ContactsContract_SyncColumns_VERSION : String = "version"

///|
pub fn[T : @JniRuntime.JavaObject] ContactsContract_SyncColumns::cast(
  obj : T,
) -> ContactsContract_SyncColumns? {
  @JniRuntime.cast(obj.as_jobject())
}
