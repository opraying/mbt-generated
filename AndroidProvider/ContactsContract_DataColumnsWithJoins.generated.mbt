///|
/// Combines all columns returned by `ContactsContract.Data` table queries.
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.DataColumnsWithJoins>
/// java: android.provider.ContactsContract$DataColumnsWithJoins
pub struct ContactsContract_DataColumnsWithJoins(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContactsContract_DataColumnsWithJoins with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_DataColumnsWithJoins with fn from_jobject(
  obj,
) {
  ContactsContract_DataColumnsWithJoins(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_DataColumnsWithJoins with fn static_class_name() {
  Some(b"android/provider/ContactsContract$DataColumnsWithJoins")
}

///|
pub impl Eq for ContactsContract_DataColumnsWithJoins with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ContactsContract_DataColumnsWithJoins with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContactsContract_DataColumnsWithJoins with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContactsContract_DataColumnsWithJoins with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContactsContract_DataColumnsWithJoins with Eq::{equal, not_equal}

///|
pub extend ContactsContract_DataColumnsWithJoins with Hash::{hash_combine, hash}

///|
pub extend ContactsContract_DataColumnsWithJoins with Show::{output, to_string}

///|
pub impl @debug.Debug for ContactsContract_DataColumnsWithJoins with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ContactsContract_DataColumnsWithJoins",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContactsContract_DataColumnsWithJoins with @debug.Debug::{to_repr}

///|
pub(open) trait IsContactsContract_DataColumnsWithJoins {
  fn as_contacts_contract_data_columns_with_joins(Self) -> ContactsContract_DataColumnsWithJoins
}

///|
pub impl IsContactsContract_DataColumnsWithJoins for ContactsContract_DataColumnsWithJoins with fn as_contacts_contract_data_columns_with_joins(
  self,
) {
  self
}

///|
pub extend ContactsContract_DataColumnsWithJoins with IsContactsContract_DataColumnsWithJoins::{
  as_contacts_contract_data_columns_with_joins,
}

///|
pub impl IsBaseColumns for ContactsContract_DataColumnsWithJoins with fn as_base_columns(
  self,
) {
  BaseColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_DataColumnsWithJoins with IsBaseColumns::{
  as_base_columns,
}

///|
pub impl IsContactsContract_ContactNameColumns for ContactsContract_DataColumnsWithJoins with fn as_contacts_contract_contact_name_columns(
  self,
) {
  ContactsContract_ContactNameColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_DataColumnsWithJoins with IsContactsContract_ContactNameColumns::{
  as_contacts_contract_contact_name_columns,
}

///|
pub impl IsContactsContract_ContactOptionsColumns for ContactsContract_DataColumnsWithJoins with fn as_contacts_contract_contact_options_columns(
  self,
) {
  ContactsContract_ContactOptionsColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_DataColumnsWithJoins with IsContactsContract_ContactOptionsColumns::{
  as_contacts_contract_contact_options_columns,
}

///|
pub impl IsContactsContract_ContactStatusColumns for ContactsContract_DataColumnsWithJoins with fn as_contacts_contract_contact_status_columns(
  self,
) {
  ContactsContract_ContactStatusColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_DataColumnsWithJoins with IsContactsContract_ContactStatusColumns::{
  as_contacts_contract_contact_status_columns,
}

///|
pub impl IsContactsContract_ContactsColumns for ContactsContract_DataColumnsWithJoins with fn as_contacts_contract_contacts_columns(
  self,
) {
  ContactsContract_ContactsColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_DataColumnsWithJoins with IsContactsContract_ContactsColumns::{
  as_contacts_contract_contacts_columns,
}

///|
pub impl IsContactsContract_DataColumns for ContactsContract_DataColumnsWithJoins with fn as_contacts_contract_data_columns(
  self,
) {
  ContactsContract_DataColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_DataColumnsWithJoins with IsContactsContract_DataColumns::{
  as_contacts_contract_data_columns,
}

///|
pub impl IsContactsContract_DataUsageStatColumns for ContactsContract_DataColumnsWithJoins with fn as_contacts_contract_data_usage_stat_columns(
  self,
) {
  ContactsContract_DataUsageStatColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_DataColumnsWithJoins with IsContactsContract_DataUsageStatColumns::{
  as_contacts_contract_data_usage_stat_columns,
}

///|
pub impl IsContactsContract_RawContactsColumns for ContactsContract_DataColumnsWithJoins with fn as_contacts_contract_raw_contacts_columns(
  self,
) {
  ContactsContract_RawContactsColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_DataColumnsWithJoins with IsContactsContract_RawContactsColumns::{
  as_contacts_contract_raw_contacts_columns,
}

///|
pub impl IsContactsContract_StatusColumns for ContactsContract_DataColumnsWithJoins with fn as_contacts_contract_status_columns(
  self,
) {
  ContactsContract_StatusColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_DataColumnsWithJoins with IsContactsContract_StatusColumns::{
  as_contacts_contract_status_columns,
}

///|
pub impl @JavaLang.IsObject for ContactsContract_DataColumnsWithJoins with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContactsContract_DataColumnsWithJoins with @JavaLang.IsObject::{
  as_object,
}

///|
pub fn[T : @JniRuntime.JavaObject] ContactsContract_DataColumnsWithJoins::cast(
  obj : T,
) -> ContactsContract_DataColumnsWithJoins? {
  @JniRuntime.cast(obj.as_jobject())
}
