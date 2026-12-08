///|
/// A data kind representing the contact's nickname.
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Nickname>
/// java: android.provider.ContactsContract$CommonDataKinds$Nickname
pub struct ContactsContract_CommonDataKinds_Nickname(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContactsContract_CommonDataKinds_Nickname with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_CommonDataKinds_Nickname with fn from_jobject(
  obj,
) {
  ContactsContract_CommonDataKinds_Nickname(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_CommonDataKinds_Nickname with fn static_class_name() {
  Some(b"android/provider/ContactsContract$CommonDataKinds$Nickname")
}

///|
pub impl Eq for ContactsContract_CommonDataKinds_Nickname with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ContactsContract_CommonDataKinds_Nickname with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContactsContract_CommonDataKinds_Nickname with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContactsContract_CommonDataKinds_Nickname with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContactsContract_CommonDataKinds_Nickname with Eq::{equal, not_equal}

///|
pub extend ContactsContract_CommonDataKinds_Nickname with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ContactsContract_CommonDataKinds_Nickname with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ContactsContract_CommonDataKinds_Nickname with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ContactsContract_CommonDataKinds_Nickname",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContactsContract_CommonDataKinds_Nickname with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsContactsContract_CommonDataKinds_Nickname {
  fn as_contacts_contract_common_data_kinds_nickname(Self) -> ContactsContract_CommonDataKinds_Nickname
}

///|
pub impl IsContactsContract_CommonDataKinds_Nickname for ContactsContract_CommonDataKinds_Nickname with fn as_contacts_contract_common_data_kinds_nickname(
  self,
) {
  self
}

///|
pub extend ContactsContract_CommonDataKinds_Nickname with IsContactsContract_CommonDataKinds_Nickname::{
  as_contacts_contract_common_data_kinds_nickname,
}

///|
pub impl IsBaseColumns for ContactsContract_CommonDataKinds_Nickname with fn as_base_columns(
  self,
) {
  BaseColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_CommonDataKinds_Nickname with IsBaseColumns::{
  as_base_columns,
}

///|
pub impl IsContactsContract_CommonDataKinds_BaseTypes for ContactsContract_CommonDataKinds_Nickname with fn as_contacts_contract_common_data_kinds_base_types(
  self,
) {
  ContactsContract_CommonDataKinds_BaseTypes::from_jobject(self.0)
}

///|
pub extend ContactsContract_CommonDataKinds_Nickname with IsContactsContract_CommonDataKinds_BaseTypes::{
  as_contacts_contract_common_data_kinds_base_types,
}

///|
pub impl IsContactsContract_CommonDataKinds_CommonColumns for ContactsContract_CommonDataKinds_Nickname with fn as_contacts_contract_common_data_kinds_common_columns(
  self,
) {
  ContactsContract_CommonDataKinds_CommonColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_CommonDataKinds_Nickname with IsContactsContract_CommonDataKinds_CommonColumns::{
  as_contacts_contract_common_data_kinds_common_columns,
}

///|
pub impl IsContactsContract_ContactNameColumns for ContactsContract_CommonDataKinds_Nickname with fn as_contacts_contract_contact_name_columns(
  self,
) {
  ContactsContract_ContactNameColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_CommonDataKinds_Nickname with IsContactsContract_ContactNameColumns::{
  as_contacts_contract_contact_name_columns,
}

///|
pub impl IsContactsContract_ContactOptionsColumns for ContactsContract_CommonDataKinds_Nickname with fn as_contacts_contract_contact_options_columns(
  self,
) {
  ContactsContract_ContactOptionsColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_CommonDataKinds_Nickname with IsContactsContract_ContactOptionsColumns::{
  as_contacts_contract_contact_options_columns,
}

///|
pub impl IsContactsContract_ContactStatusColumns for ContactsContract_CommonDataKinds_Nickname with fn as_contacts_contract_contact_status_columns(
  self,
) {
  ContactsContract_ContactStatusColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_CommonDataKinds_Nickname with IsContactsContract_ContactStatusColumns::{
  as_contacts_contract_contact_status_columns,
}

///|
pub impl IsContactsContract_ContactsColumns for ContactsContract_CommonDataKinds_Nickname with fn as_contacts_contract_contacts_columns(
  self,
) {
  ContactsContract_ContactsColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_CommonDataKinds_Nickname with IsContactsContract_ContactsColumns::{
  as_contacts_contract_contacts_columns,
}

///|
pub impl IsContactsContract_DataColumns for ContactsContract_CommonDataKinds_Nickname with fn as_contacts_contract_data_columns(
  self,
) {
  ContactsContract_DataColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_CommonDataKinds_Nickname with IsContactsContract_DataColumns::{
  as_contacts_contract_data_columns,
}

///|
pub impl IsContactsContract_DataColumnsWithJoins for ContactsContract_CommonDataKinds_Nickname with fn as_contacts_contract_data_columns_with_joins(
  self,
) {
  ContactsContract_DataColumnsWithJoins::from_jobject(self.0)
}

///|
pub extend ContactsContract_CommonDataKinds_Nickname with IsContactsContract_DataColumnsWithJoins::{
  as_contacts_contract_data_columns_with_joins,
}

///|
pub impl IsContactsContract_DataUsageStatColumns for ContactsContract_CommonDataKinds_Nickname with fn as_contacts_contract_data_usage_stat_columns(
  self,
) {
  ContactsContract_DataUsageStatColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_CommonDataKinds_Nickname with IsContactsContract_DataUsageStatColumns::{
  as_contacts_contract_data_usage_stat_columns,
}

///|
pub impl IsContactsContract_RawContactsColumns for ContactsContract_CommonDataKinds_Nickname with fn as_contacts_contract_raw_contacts_columns(
  self,
) {
  ContactsContract_RawContactsColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_CommonDataKinds_Nickname with IsContactsContract_RawContactsColumns::{
  as_contacts_contract_raw_contacts_columns,
}

///|
pub impl IsContactsContract_StatusColumns for ContactsContract_CommonDataKinds_Nickname with fn as_contacts_contract_status_columns(
  self,
) {
  ContactsContract_StatusColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_CommonDataKinds_Nickname with IsContactsContract_StatusColumns::{
  as_contacts_contract_status_columns,
}

///|
pub impl @JavaLang.IsObject for ContactsContract_CommonDataKinds_Nickname with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContactsContract_CommonDataKinds_Nickname with @JavaLang.IsObject::{
  as_object,
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Nickname#CONTENT_ITEM_TYPE>
pub const ContactsContract_CommonDataKinds_Nickname_CONTENT_ITEM_TYPE : String = "vnd.android.cursor.item/nickname"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Nickname#EXTRA_ADDRESS_BOOK_INDEX>
pub const ContactsContract_CommonDataKinds_Nickname_EXTRA_ADDRESS_BOOK_INDEX : String = "android.provider.extra.ADDRESS_BOOK_INDEX"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Nickname#EXTRA_ADDRESS_BOOK_INDEX_COUNTS>
pub const ContactsContract_CommonDataKinds_Nickname_EXTRA_ADDRESS_BOOK_INDEX_COUNTS : String = "android.provider.extra.ADDRESS_BOOK_INDEX_COUNTS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Nickname#EXTRA_ADDRESS_BOOK_INDEX_TITLES>
pub const ContactsContract_CommonDataKinds_Nickname_EXTRA_ADDRESS_BOOK_INDEX_TITLES : String = "android.provider.extra.ADDRESS_BOOK_INDEX_TITLES"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Nickname#NAME>
pub const ContactsContract_CommonDataKinds_Nickname_NAME : String = "data1"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Nickname#TYPE_DEFAULT>
pub const ContactsContract_CommonDataKinds_Nickname_TYPE_DEFAULT : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Nickname#TYPE_INITIALS>
pub const ContactsContract_CommonDataKinds_Nickname_TYPE_INITIALS : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Nickname#TYPE_MAIDEN_NAME>
pub const ContactsContract_CommonDataKinds_Nickname_TYPE_MAIDEN_NAME : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Nickname#TYPE_MAINDEN_NAME>
pub const ContactsContract_CommonDataKinds_Nickname_TYPE_MAINDEN_NAME : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Nickname#TYPE_OTHER_NAME>
pub const ContactsContract_CommonDataKinds_Nickname_TYPE_OTHER_NAME : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Nickname#TYPE_SHORT_NAME>
pub const ContactsContract_CommonDataKinds_Nickname_TYPE_SHORT_NAME : Int32 = 4

///|
pub fn[T : @JniRuntime.JavaObject] ContactsContract_CommonDataKinds_Nickname::cast(
  obj : T,
) -> ContactsContract_CommonDataKinds_Nickname? {
  @JniRuntime.cast(obj.as_jobject())
}
