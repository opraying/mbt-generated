///|
/// A data kind representing an organization.
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Organization>
/// java: android.provider.ContactsContract$CommonDataKinds$Organization
pub struct ContactsContract_CommonDataKinds_Organization(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContactsContract_CommonDataKinds_Organization with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_CommonDataKinds_Organization with fn from_jobject(
  obj,
) {
  ContactsContract_CommonDataKinds_Organization(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_CommonDataKinds_Organization with fn static_class_name() {
  Some(b"android/provider/ContactsContract$CommonDataKinds$Organization")
}

///|
pub impl Eq for ContactsContract_CommonDataKinds_Organization with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ContactsContract_CommonDataKinds_Organization with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContactsContract_CommonDataKinds_Organization with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContactsContract_CommonDataKinds_Organization with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContactsContract_CommonDataKinds_Organization with Eq::{
  equal,
  not_equal,
}

///|
pub extend ContactsContract_CommonDataKinds_Organization with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ContactsContract_CommonDataKinds_Organization with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ContactsContract_CommonDataKinds_Organization with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ContactsContract_CommonDataKinds_Organization",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContactsContract_CommonDataKinds_Organization with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsContactsContract_CommonDataKinds_Organization {
  fn as_contacts_contract_common_data_kinds_organization(Self) -> ContactsContract_CommonDataKinds_Organization
}

///|
pub impl IsContactsContract_CommonDataKinds_Organization for ContactsContract_CommonDataKinds_Organization with fn as_contacts_contract_common_data_kinds_organization(
  self,
) {
  self
}

///|
pub extend ContactsContract_CommonDataKinds_Organization with IsContactsContract_CommonDataKinds_Organization::{
  as_contacts_contract_common_data_kinds_organization,
}

///|
pub impl IsBaseColumns for ContactsContract_CommonDataKinds_Organization with fn as_base_columns(
  self,
) {
  BaseColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_CommonDataKinds_Organization with IsBaseColumns::{
  as_base_columns,
}

///|
pub impl IsContactsContract_CommonDataKinds_BaseTypes for ContactsContract_CommonDataKinds_Organization with fn as_contacts_contract_common_data_kinds_base_types(
  self,
) {
  ContactsContract_CommonDataKinds_BaseTypes::from_jobject(self.0)
}

///|
pub extend ContactsContract_CommonDataKinds_Organization with IsContactsContract_CommonDataKinds_BaseTypes::{
  as_contacts_contract_common_data_kinds_base_types,
}

///|
pub impl IsContactsContract_CommonDataKinds_CommonColumns for ContactsContract_CommonDataKinds_Organization with fn as_contacts_contract_common_data_kinds_common_columns(
  self,
) {
  ContactsContract_CommonDataKinds_CommonColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_CommonDataKinds_Organization with IsContactsContract_CommonDataKinds_CommonColumns::{
  as_contacts_contract_common_data_kinds_common_columns,
}

///|
pub impl IsContactsContract_ContactNameColumns for ContactsContract_CommonDataKinds_Organization with fn as_contacts_contract_contact_name_columns(
  self,
) {
  ContactsContract_ContactNameColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_CommonDataKinds_Organization with IsContactsContract_ContactNameColumns::{
  as_contacts_contract_contact_name_columns,
}

///|
pub impl IsContactsContract_ContactOptionsColumns for ContactsContract_CommonDataKinds_Organization with fn as_contacts_contract_contact_options_columns(
  self,
) {
  ContactsContract_ContactOptionsColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_CommonDataKinds_Organization with IsContactsContract_ContactOptionsColumns::{
  as_contacts_contract_contact_options_columns,
}

///|
pub impl IsContactsContract_ContactStatusColumns for ContactsContract_CommonDataKinds_Organization with fn as_contacts_contract_contact_status_columns(
  self,
) {
  ContactsContract_ContactStatusColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_CommonDataKinds_Organization with IsContactsContract_ContactStatusColumns::{
  as_contacts_contract_contact_status_columns,
}

///|
pub impl IsContactsContract_ContactsColumns for ContactsContract_CommonDataKinds_Organization with fn as_contacts_contract_contacts_columns(
  self,
) {
  ContactsContract_ContactsColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_CommonDataKinds_Organization with IsContactsContract_ContactsColumns::{
  as_contacts_contract_contacts_columns,
}

///|
pub impl IsContactsContract_DataColumns for ContactsContract_CommonDataKinds_Organization with fn as_contacts_contract_data_columns(
  self,
) {
  ContactsContract_DataColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_CommonDataKinds_Organization with IsContactsContract_DataColumns::{
  as_contacts_contract_data_columns,
}

///|
pub impl IsContactsContract_DataColumnsWithJoins for ContactsContract_CommonDataKinds_Organization with fn as_contacts_contract_data_columns_with_joins(
  self,
) {
  ContactsContract_DataColumnsWithJoins::from_jobject(self.0)
}

///|
pub extend ContactsContract_CommonDataKinds_Organization with IsContactsContract_DataColumnsWithJoins::{
  as_contacts_contract_data_columns_with_joins,
}

///|
pub impl IsContactsContract_DataUsageStatColumns for ContactsContract_CommonDataKinds_Organization with fn as_contacts_contract_data_usage_stat_columns(
  self,
) {
  ContactsContract_DataUsageStatColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_CommonDataKinds_Organization with IsContactsContract_DataUsageStatColumns::{
  as_contacts_contract_data_usage_stat_columns,
}

///|
pub impl IsContactsContract_RawContactsColumns for ContactsContract_CommonDataKinds_Organization with fn as_contacts_contract_raw_contacts_columns(
  self,
) {
  ContactsContract_RawContactsColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_CommonDataKinds_Organization with IsContactsContract_RawContactsColumns::{
  as_contacts_contract_raw_contacts_columns,
}

///|
pub impl IsContactsContract_StatusColumns for ContactsContract_CommonDataKinds_Organization with fn as_contacts_contract_status_columns(
  self,
) {
  ContactsContract_StatusColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_CommonDataKinds_Organization with IsContactsContract_StatusColumns::{
  as_contacts_contract_status_columns,
}

///|
pub impl @JavaLang.IsObject for ContactsContract_CommonDataKinds_Organization with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContactsContract_CommonDataKinds_Organization with @JavaLang.IsObject::{
  as_object,
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Organization#COMPANY>
pub const ContactsContract_CommonDataKinds_Organization_COMPANY : String = "data1"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Organization#CONTENT_ITEM_TYPE>
pub const ContactsContract_CommonDataKinds_Organization_CONTENT_ITEM_TYPE : String = "vnd.android.cursor.item/organization"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Organization#DEPARTMENT>
pub const ContactsContract_CommonDataKinds_Organization_DEPARTMENT : String = "data5"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Organization#EXTRA_ADDRESS_BOOK_INDEX>
pub const ContactsContract_CommonDataKinds_Organization_EXTRA_ADDRESS_BOOK_INDEX : String = "android.provider.extra.ADDRESS_BOOK_INDEX"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Organization#EXTRA_ADDRESS_BOOK_INDEX_COUNTS>
pub const ContactsContract_CommonDataKinds_Organization_EXTRA_ADDRESS_BOOK_INDEX_COUNTS : String = "android.provider.extra.ADDRESS_BOOK_INDEX_COUNTS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Organization#EXTRA_ADDRESS_BOOK_INDEX_TITLES>
pub const ContactsContract_CommonDataKinds_Organization_EXTRA_ADDRESS_BOOK_INDEX_TITLES : String = "android.provider.extra.ADDRESS_BOOK_INDEX_TITLES"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Organization#JOB_DESCRIPTION>
pub const ContactsContract_CommonDataKinds_Organization_JOB_DESCRIPTION : String = "data6"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Organization#OFFICE_LOCATION>
pub const ContactsContract_CommonDataKinds_Organization_OFFICE_LOCATION : String = "data9"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Organization#PHONETIC_NAME>
pub const ContactsContract_CommonDataKinds_Organization_PHONETIC_NAME : String = "data8"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Organization#PHONETIC_NAME_STYLE>
pub const ContactsContract_CommonDataKinds_Organization_PHONETIC_NAME_STYLE : String = "data10"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Organization#SYMBOL>
pub const ContactsContract_CommonDataKinds_Organization_SYMBOL : String = "data7"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Organization#TITLE>
pub const ContactsContract_CommonDataKinds_Organization_TITLE : String = "data4"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Organization#TYPE_OTHER>
pub const ContactsContract_CommonDataKinds_Organization_TYPE_OTHER : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Organization#TYPE_WORK>
pub const ContactsContract_CommonDataKinds_Organization_TYPE_WORK : Int32 = 1

///|
let m_contacts_contract_common_data_kinds_organization__get_type_label : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/ContactsContract$CommonDataKinds$Organization", b"getTypeLabel",
  b"(Landroid/content/res/Resources;ILjava/lang/CharSequence;)Ljava/lang/CharSequence;",
  true,
)

///|
/// Return a `CharSequence` that best describes the given type, possibly substituting the given `#LABEL` value for `#TYPE_CUSTOM`.
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Organization#getTypeLabel(android.content.res.Resources,%20int,%20java.lang.CharSequence)>
pub fn[T0 : @AndroidContentRes.IsResources, T2 : @JavaLang.ToCharSequence] ContactsContract_CommonDataKinds_Organization::get_type_label(
  res : T0,
  type_ : Int32,
  label : T2,
) -> @JavaLang.CharSequence? {
  let args = m_contacts_contract_common_data_kinds_organization__get_type_label.borrow_args(
    3,
  )
  let held0 = res.as_resources().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, type_)
  let held2 = label.to_char_sequence()
  args.set_obj(2, held2)
  let value = m_contacts_contract_common_data_kinds_organization__get_type_label.invoke_static_obj(
    args,
  )
  m_contacts_contract_common_data_kinds_organization__get_type_label.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_contacts_contract_common_data_kinds_organization__get_type_label_resource : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/ContactsContract$CommonDataKinds$Organization", b"getTypeLabelResource",
  b"(I)I", true,
)

///|
/// Return the string resource that best describes the given `#TYPE`.
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Organization#getTypeLabelResource(int)>
pub fn ContactsContract_CommonDataKinds_Organization::get_type_label_resource(
  type_ : Int32,
) -> Int32 {
  let args = m_contacts_contract_common_data_kinds_organization__get_type_label_resource.borrow_args(
    1,
  )
  args.set_i32(0, type_)
  let value = m_contacts_contract_common_data_kinds_organization__get_type_label_resource.invoke_static_i32(
    args,
  )
  m_contacts_contract_common_data_kinds_organization__get_type_label_resource.release_args()
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] ContactsContract_CommonDataKinds_Organization::cast(
  obj : T,
) -> ContactsContract_CommonDataKinds_Organization? {
  @JniRuntime.cast(obj.as_jobject())
}
