///|
/// Generic columns for use by sync adapters.
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.BaseSyncColumns>
/// java: android.provider.ContactsContract$BaseSyncColumns
pub struct ContactsContract_BaseSyncColumns(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContactsContract_BaseSyncColumns with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_BaseSyncColumns with fn from_jobject(
  obj,
) {
  ContactsContract_BaseSyncColumns(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_BaseSyncColumns with fn static_class_name() {
  Some(b"android/provider/ContactsContract$BaseSyncColumns")
}

///|
pub impl Eq for ContactsContract_BaseSyncColumns with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ContactsContract_BaseSyncColumns with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContactsContract_BaseSyncColumns with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContactsContract_BaseSyncColumns with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContactsContract_BaseSyncColumns with Eq::{equal, not_equal}

///|
pub extend ContactsContract_BaseSyncColumns with Hash::{hash_combine, hash}

///|
pub extend ContactsContract_BaseSyncColumns with Show::{output, to_string}

///|
pub impl @debug.Debug for ContactsContract_BaseSyncColumns with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ContactsContract_BaseSyncColumns",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContactsContract_BaseSyncColumns with @debug.Debug::{to_repr}

///|
pub(open) trait IsContactsContract_BaseSyncColumns {
  fn as_contacts_contract_base_sync_columns(Self) -> ContactsContract_BaseSyncColumns
}

///|
pub impl IsContactsContract_BaseSyncColumns for ContactsContract_BaseSyncColumns with fn as_contacts_contract_base_sync_columns(
  self,
) {
  self
}

///|
pub extend ContactsContract_BaseSyncColumns with IsContactsContract_BaseSyncColumns::{
  as_contacts_contract_base_sync_columns,
}

///|
pub impl @JavaLang.IsObject for ContactsContract_BaseSyncColumns with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContactsContract_BaseSyncColumns with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.BaseSyncColumns#SYNC1>
pub const ContactsContract_BaseSyncColumns_SYNC1 : String = "sync1"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.BaseSyncColumns#SYNC2>
pub const ContactsContract_BaseSyncColumns_SYNC2 : String = "sync2"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.BaseSyncColumns#SYNC3>
pub const ContactsContract_BaseSyncColumns_SYNC3 : String = "sync3"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.BaseSyncColumns#SYNC4>
pub const ContactsContract_BaseSyncColumns_SYNC4 : String = "sync4"

///|
pub fn[T : @JniRuntime.JavaObject] ContactsContract_BaseSyncColumns::cast(
  obj : T,
) -> ContactsContract_BaseSyncColumns? {
  @JniRuntime.cast(obj.as_jobject())
}
