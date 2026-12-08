///|
/// A data kind representing the contact's proper name.
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.StructuredName>
/// java: android.provider.ContactsContract$CommonDataKinds$StructuredName
pub struct ContactsContract_CommonDataKinds_StructuredName(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContactsContract_CommonDataKinds_StructuredName with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_CommonDataKinds_StructuredName with fn from_jobject(
  obj,
) {
  ContactsContract_CommonDataKinds_StructuredName(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_CommonDataKinds_StructuredName with fn static_class_name() {
  Some(b"android/provider/ContactsContract$CommonDataKinds$StructuredName")
}

///|
pub impl Eq for ContactsContract_CommonDataKinds_StructuredName with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ContactsContract_CommonDataKinds_StructuredName with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContactsContract_CommonDataKinds_StructuredName with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContactsContract_CommonDataKinds_StructuredName with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContactsContract_CommonDataKinds_StructuredName with Eq::{
  equal,
  not_equal,
}

///|
pub extend ContactsContract_CommonDataKinds_StructuredName with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ContactsContract_CommonDataKinds_StructuredName with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ContactsContract_CommonDataKinds_StructuredName with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ContactsContract_CommonDataKinds_StructuredName",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContactsContract_CommonDataKinds_StructuredName with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsContactsContract_CommonDataKinds_StructuredName {
  fn as_contacts_contract_common_data_kinds_structured_name(Self) -> ContactsContract_CommonDataKinds_StructuredName
}

///|
pub impl IsContactsContract_CommonDataKinds_StructuredName for ContactsContract_CommonDataKinds_StructuredName with fn as_contacts_contract_common_data_kinds_structured_name(
  self,
) {
  self
}

///|
pub extend ContactsContract_CommonDataKinds_StructuredName with IsContactsContract_CommonDataKinds_StructuredName::{
  as_contacts_contract_common_data_kinds_structured_name,
}

///|
pub impl IsBaseColumns for ContactsContract_CommonDataKinds_StructuredName with fn as_base_columns(
  self,
) {
  BaseColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_CommonDataKinds_StructuredName with IsBaseColumns::{
  as_base_columns,
}

///|
pub impl IsContactsContract_ContactNameColumns for ContactsContract_CommonDataKinds_StructuredName with fn as_contacts_contract_contact_name_columns(
  self,
) {
  ContactsContract_ContactNameColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_CommonDataKinds_StructuredName with IsContactsContract_ContactNameColumns::{
  as_contacts_contract_contact_name_columns,
}

///|
pub impl IsContactsContract_ContactOptionsColumns for ContactsContract_CommonDataKinds_StructuredName with fn as_contacts_contract_contact_options_columns(
  self,
) {
  ContactsContract_ContactOptionsColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_CommonDataKinds_StructuredName with IsContactsContract_ContactOptionsColumns::{
  as_contacts_contract_contact_options_columns,
}

///|
pub impl IsContactsContract_ContactStatusColumns for ContactsContract_CommonDataKinds_StructuredName with fn as_contacts_contract_contact_status_columns(
  self,
) {
  ContactsContract_ContactStatusColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_CommonDataKinds_StructuredName with IsContactsContract_ContactStatusColumns::{
  as_contacts_contract_contact_status_columns,
}

///|
pub impl IsContactsContract_ContactsColumns for ContactsContract_CommonDataKinds_StructuredName with fn as_contacts_contract_contacts_columns(
  self,
) {
  ContactsContract_ContactsColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_CommonDataKinds_StructuredName with IsContactsContract_ContactsColumns::{
  as_contacts_contract_contacts_columns,
}

///|
pub impl IsContactsContract_DataColumns for ContactsContract_CommonDataKinds_StructuredName with fn as_contacts_contract_data_columns(
  self,
) {
  ContactsContract_DataColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_CommonDataKinds_StructuredName with IsContactsContract_DataColumns::{
  as_contacts_contract_data_columns,
}

///|
pub impl IsContactsContract_DataColumnsWithJoins for ContactsContract_CommonDataKinds_StructuredName with fn as_contacts_contract_data_columns_with_joins(
  self,
) {
  ContactsContract_DataColumnsWithJoins::from_jobject(self.0)
}

///|
pub extend ContactsContract_CommonDataKinds_StructuredName with IsContactsContract_DataColumnsWithJoins::{
  as_contacts_contract_data_columns_with_joins,
}

///|
pub impl IsContactsContract_DataUsageStatColumns for ContactsContract_CommonDataKinds_StructuredName with fn as_contacts_contract_data_usage_stat_columns(
  self,
) {
  ContactsContract_DataUsageStatColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_CommonDataKinds_StructuredName with IsContactsContract_DataUsageStatColumns::{
  as_contacts_contract_data_usage_stat_columns,
}

///|
pub impl IsContactsContract_RawContactsColumns for ContactsContract_CommonDataKinds_StructuredName with fn as_contacts_contract_raw_contacts_columns(
  self,
) {
  ContactsContract_RawContactsColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_CommonDataKinds_StructuredName with IsContactsContract_RawContactsColumns::{
  as_contacts_contract_raw_contacts_columns,
}

///|
pub impl IsContactsContract_StatusColumns for ContactsContract_CommonDataKinds_StructuredName with fn as_contacts_contract_status_columns(
  self,
) {
  ContactsContract_StatusColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_CommonDataKinds_StructuredName with IsContactsContract_StatusColumns::{
  as_contacts_contract_status_columns,
}

///|
pub impl @JavaLang.IsObject for ContactsContract_CommonDataKinds_StructuredName with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContactsContract_CommonDataKinds_StructuredName with @JavaLang.IsObject::{
  as_object,
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.StructuredName#CONTENT_ITEM_TYPE>
pub const ContactsContract_CommonDataKinds_StructuredName_CONTENT_ITEM_TYPE : String = "vnd.android.cursor.item/name"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.StructuredName#DISPLAY_NAME>
pub const ContactsContract_CommonDataKinds_StructuredName_DISPLAY_NAME : String = "data1"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.StructuredName#EXTRA_ADDRESS_BOOK_INDEX>
pub const ContactsContract_CommonDataKinds_StructuredName_EXTRA_ADDRESS_BOOK_INDEX : String = "android.provider.extra.ADDRESS_BOOK_INDEX"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.StructuredName#EXTRA_ADDRESS_BOOK_INDEX_COUNTS>
pub const ContactsContract_CommonDataKinds_StructuredName_EXTRA_ADDRESS_BOOK_INDEX_COUNTS : String = "android.provider.extra.ADDRESS_BOOK_INDEX_COUNTS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.StructuredName#EXTRA_ADDRESS_BOOK_INDEX_TITLES>
pub const ContactsContract_CommonDataKinds_StructuredName_EXTRA_ADDRESS_BOOK_INDEX_TITLES : String = "android.provider.extra.ADDRESS_BOOK_INDEX_TITLES"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.StructuredName#FAMILY_NAME>
pub const ContactsContract_CommonDataKinds_StructuredName_FAMILY_NAME : String = "data3"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.StructuredName#FULL_NAME_STYLE>
pub const ContactsContract_CommonDataKinds_StructuredName_FULL_NAME_STYLE : String = "data10"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.StructuredName#GIVEN_NAME>
pub const ContactsContract_CommonDataKinds_StructuredName_GIVEN_NAME : String = "data2"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.StructuredName#MIDDLE_NAME>
pub const ContactsContract_CommonDataKinds_StructuredName_MIDDLE_NAME : String = "data5"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.StructuredName#PHONETIC_FAMILY_NAME>
pub const ContactsContract_CommonDataKinds_StructuredName_PHONETIC_FAMILY_NAME : String = "data9"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.StructuredName#PHONETIC_GIVEN_NAME>
pub const ContactsContract_CommonDataKinds_StructuredName_PHONETIC_GIVEN_NAME : String = "data7"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.StructuredName#PHONETIC_MIDDLE_NAME>
pub const ContactsContract_CommonDataKinds_StructuredName_PHONETIC_MIDDLE_NAME : String = "data8"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.StructuredName#PHONETIC_NAME_STYLE>
pub const ContactsContract_CommonDataKinds_StructuredName_PHONETIC_NAME_STYLE : String = "data11"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.StructuredName#PREFIX>
pub const ContactsContract_CommonDataKinds_StructuredName_PREFIX : String = "data4"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.StructuredName#SUFFIX>
pub const ContactsContract_CommonDataKinds_StructuredName_SUFFIX : String = "data6"

///|
pub fn[T : @JniRuntime.JavaObject] ContactsContract_CommonDataKinds_StructuredName::cast(
  obj : T,
) -> ContactsContract_CommonDataKinds_StructuredName? {
  @JniRuntime.cast(obj.as_jobject())
}
