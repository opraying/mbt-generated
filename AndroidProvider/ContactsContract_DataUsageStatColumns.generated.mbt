///|
/// Columns in the Data_Usage_Stat table
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.DataUsageStatColumns>
/// java: android.provider.ContactsContract$DataUsageStatColumns
pub struct ContactsContract_DataUsageStatColumns(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContactsContract_DataUsageStatColumns with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_DataUsageStatColumns with fn from_jobject(
  obj,
) {
  ContactsContract_DataUsageStatColumns(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_DataUsageStatColumns with fn static_class_name() {
  Some(b"android/provider/ContactsContract$DataUsageStatColumns")
}

///|
pub impl Eq for ContactsContract_DataUsageStatColumns with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ContactsContract_DataUsageStatColumns with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContactsContract_DataUsageStatColumns with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContactsContract_DataUsageStatColumns with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContactsContract_DataUsageStatColumns with Eq::{equal, not_equal}

///|
pub extend ContactsContract_DataUsageStatColumns with Hash::{hash_combine, hash}

///|
pub extend ContactsContract_DataUsageStatColumns with Show::{output, to_string}

///|
pub impl @debug.Debug for ContactsContract_DataUsageStatColumns with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ContactsContract_DataUsageStatColumns",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContactsContract_DataUsageStatColumns with @debug.Debug::{to_repr}

///|
pub(open) trait IsContactsContract_DataUsageStatColumns {
  fn as_contacts_contract_data_usage_stat_columns(Self) -> ContactsContract_DataUsageStatColumns
}

///|
pub impl IsContactsContract_DataUsageStatColumns for ContactsContract_DataUsageStatColumns with fn as_contacts_contract_data_usage_stat_columns(
  self,
) {
  self
}

///|
pub extend ContactsContract_DataUsageStatColumns with IsContactsContract_DataUsageStatColumns::{
  as_contacts_contract_data_usage_stat_columns,
}

///|
pub impl @JavaLang.IsObject for ContactsContract_DataUsageStatColumns with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContactsContract_DataUsageStatColumns with @JavaLang.IsObject::{
  as_object,
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.DataUsageStatColumns#LAST_TIME_USED>
pub const ContactsContract_DataUsageStatColumns_LAST_TIME_USED : String = "last_time_used"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.DataUsageStatColumns#TIMES_USED>
pub const ContactsContract_DataUsageStatColumns_TIMES_USED : String = "times_used"

///|
pub fn[T : @JniRuntime.JavaObject] ContactsContract_DataUsageStatColumns::cast(
  obj : T,
) -> ContactsContract_DataUsageStatColumns? {
  @JniRuntime.cast(obj.as_jobject())
}
