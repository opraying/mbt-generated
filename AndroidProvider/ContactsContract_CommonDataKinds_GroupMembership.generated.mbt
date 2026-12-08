///|
/// Group Membership.
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.GroupMembership>
/// java: android.provider.ContactsContract$CommonDataKinds$GroupMembership
pub struct ContactsContract_CommonDataKinds_GroupMembership(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContactsContract_CommonDataKinds_GroupMembership with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_CommonDataKinds_GroupMembership with fn from_jobject(
  obj,
) {
  ContactsContract_CommonDataKinds_GroupMembership(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_CommonDataKinds_GroupMembership with fn static_class_name() {
  Some(b"android/provider/ContactsContract$CommonDataKinds$GroupMembership")
}

///|
pub impl Eq for ContactsContract_CommonDataKinds_GroupMembership with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ContactsContract_CommonDataKinds_GroupMembership with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContactsContract_CommonDataKinds_GroupMembership with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContactsContract_CommonDataKinds_GroupMembership with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContactsContract_CommonDataKinds_GroupMembership with Eq::{
  equal,
  not_equal,
}

///|
pub extend ContactsContract_CommonDataKinds_GroupMembership with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ContactsContract_CommonDataKinds_GroupMembership with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ContactsContract_CommonDataKinds_GroupMembership with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ContactsContract_CommonDataKinds_GroupMembership",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContactsContract_CommonDataKinds_GroupMembership with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsContactsContract_CommonDataKinds_GroupMembership {
  fn as_contacts_contract_common_data_kinds_group_membership(Self) -> ContactsContract_CommonDataKinds_GroupMembership
}

///|
pub impl IsContactsContract_CommonDataKinds_GroupMembership for ContactsContract_CommonDataKinds_GroupMembership with fn as_contacts_contract_common_data_kinds_group_membership(
  self,
) {
  self
}

///|
pub extend ContactsContract_CommonDataKinds_GroupMembership with IsContactsContract_CommonDataKinds_GroupMembership::{
  as_contacts_contract_common_data_kinds_group_membership,
}

///|
pub impl IsBaseColumns for ContactsContract_CommonDataKinds_GroupMembership with fn as_base_columns(
  self,
) {
  BaseColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_CommonDataKinds_GroupMembership with IsBaseColumns::{
  as_base_columns,
}

///|
pub impl IsContactsContract_ContactNameColumns for ContactsContract_CommonDataKinds_GroupMembership with fn as_contacts_contract_contact_name_columns(
  self,
) {
  ContactsContract_ContactNameColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_CommonDataKinds_GroupMembership with IsContactsContract_ContactNameColumns::{
  as_contacts_contract_contact_name_columns,
}

///|
pub impl IsContactsContract_ContactOptionsColumns for ContactsContract_CommonDataKinds_GroupMembership with fn as_contacts_contract_contact_options_columns(
  self,
) {
  ContactsContract_ContactOptionsColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_CommonDataKinds_GroupMembership with IsContactsContract_ContactOptionsColumns::{
  as_contacts_contract_contact_options_columns,
}

///|
pub impl IsContactsContract_ContactStatusColumns for ContactsContract_CommonDataKinds_GroupMembership with fn as_contacts_contract_contact_status_columns(
  self,
) {
  ContactsContract_ContactStatusColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_CommonDataKinds_GroupMembership with IsContactsContract_ContactStatusColumns::{
  as_contacts_contract_contact_status_columns,
}

///|
pub impl IsContactsContract_ContactsColumns for ContactsContract_CommonDataKinds_GroupMembership with fn as_contacts_contract_contacts_columns(
  self,
) {
  ContactsContract_ContactsColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_CommonDataKinds_GroupMembership with IsContactsContract_ContactsColumns::{
  as_contacts_contract_contacts_columns,
}

///|
pub impl IsContactsContract_DataColumns for ContactsContract_CommonDataKinds_GroupMembership with fn as_contacts_contract_data_columns(
  self,
) {
  ContactsContract_DataColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_CommonDataKinds_GroupMembership with IsContactsContract_DataColumns::{
  as_contacts_contract_data_columns,
}

///|
pub impl IsContactsContract_DataColumnsWithJoins for ContactsContract_CommonDataKinds_GroupMembership with fn as_contacts_contract_data_columns_with_joins(
  self,
) {
  ContactsContract_DataColumnsWithJoins::from_jobject(self.0)
}

///|
pub extend ContactsContract_CommonDataKinds_GroupMembership with IsContactsContract_DataColumnsWithJoins::{
  as_contacts_contract_data_columns_with_joins,
}

///|
pub impl IsContactsContract_DataUsageStatColumns for ContactsContract_CommonDataKinds_GroupMembership with fn as_contacts_contract_data_usage_stat_columns(
  self,
) {
  ContactsContract_DataUsageStatColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_CommonDataKinds_GroupMembership with IsContactsContract_DataUsageStatColumns::{
  as_contacts_contract_data_usage_stat_columns,
}

///|
pub impl IsContactsContract_RawContactsColumns for ContactsContract_CommonDataKinds_GroupMembership with fn as_contacts_contract_raw_contacts_columns(
  self,
) {
  ContactsContract_RawContactsColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_CommonDataKinds_GroupMembership with IsContactsContract_RawContactsColumns::{
  as_contacts_contract_raw_contacts_columns,
}

///|
pub impl IsContactsContract_StatusColumns for ContactsContract_CommonDataKinds_GroupMembership with fn as_contacts_contract_status_columns(
  self,
) {
  ContactsContract_StatusColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_CommonDataKinds_GroupMembership with IsContactsContract_StatusColumns::{
  as_contacts_contract_status_columns,
}

///|
pub impl @JavaLang.IsObject for ContactsContract_CommonDataKinds_GroupMembership with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContactsContract_CommonDataKinds_GroupMembership with @JavaLang.IsObject::{
  as_object,
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.GroupMembership#CONTENT_ITEM_TYPE>
pub const ContactsContract_CommonDataKinds_GroupMembership_CONTENT_ITEM_TYPE : String = "vnd.android.cursor.item/group_membership"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.GroupMembership#EXTRA_ADDRESS_BOOK_INDEX>
pub const ContactsContract_CommonDataKinds_GroupMembership_EXTRA_ADDRESS_BOOK_INDEX : String = "android.provider.extra.ADDRESS_BOOK_INDEX"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.GroupMembership#EXTRA_ADDRESS_BOOK_INDEX_COUNTS>
pub const ContactsContract_CommonDataKinds_GroupMembership_EXTRA_ADDRESS_BOOK_INDEX_COUNTS : String = "android.provider.extra.ADDRESS_BOOK_INDEX_COUNTS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.GroupMembership#EXTRA_ADDRESS_BOOK_INDEX_TITLES>
pub const ContactsContract_CommonDataKinds_GroupMembership_EXTRA_ADDRESS_BOOK_INDEX_TITLES : String = "android.provider.extra.ADDRESS_BOOK_INDEX_TITLES"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.GroupMembership#GROUP_ROW_ID>
pub const ContactsContract_CommonDataKinds_GroupMembership_GROUP_ROW_ID : String = "data1"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.GroupMembership#GROUP_SOURCE_ID>
pub const ContactsContract_CommonDataKinds_GroupMembership_GROUP_SOURCE_ID : String = "group_sourceid"

///|
pub fn[T : @JniRuntime.JavaObject] ContactsContract_CommonDataKinds_GroupMembership::cast(
  obj : T,
) -> ContactsContract_CommonDataKinds_GroupMembership? {
  @JniRuntime.cast(obj.as_jobject())
}
