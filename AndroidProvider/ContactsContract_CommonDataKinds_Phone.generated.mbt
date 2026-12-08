///|
/// A data kind representing a telephone number.
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Phone>
/// java: android.provider.ContactsContract$CommonDataKinds$Phone
pub struct ContactsContract_CommonDataKinds_Phone(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContactsContract_CommonDataKinds_Phone with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_CommonDataKinds_Phone with fn from_jobject(
  obj,
) {
  ContactsContract_CommonDataKinds_Phone(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_CommonDataKinds_Phone with fn static_class_name() {
  Some(b"android/provider/ContactsContract$CommonDataKinds$Phone")
}

///|
pub impl Eq for ContactsContract_CommonDataKinds_Phone with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ContactsContract_CommonDataKinds_Phone with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContactsContract_CommonDataKinds_Phone with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContactsContract_CommonDataKinds_Phone with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContactsContract_CommonDataKinds_Phone with Eq::{equal, not_equal}

///|
pub extend ContactsContract_CommonDataKinds_Phone with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ContactsContract_CommonDataKinds_Phone with Show::{output, to_string}

///|
pub impl @debug.Debug for ContactsContract_CommonDataKinds_Phone with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ContactsContract_CommonDataKinds_Phone",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContactsContract_CommonDataKinds_Phone with @debug.Debug::{to_repr}

///|
pub(open) trait IsContactsContract_CommonDataKinds_Phone {
  fn as_contacts_contract_common_data_kinds_phone(Self) -> ContactsContract_CommonDataKinds_Phone
}

///|
pub impl IsContactsContract_CommonDataKinds_Phone for ContactsContract_CommonDataKinds_Phone with fn as_contacts_contract_common_data_kinds_phone(
  self,
) {
  self
}

///|
pub extend ContactsContract_CommonDataKinds_Phone with IsContactsContract_CommonDataKinds_Phone::{
  as_contacts_contract_common_data_kinds_phone,
}

///|
pub impl IsBaseColumns for ContactsContract_CommonDataKinds_Phone with fn as_base_columns(
  self,
) {
  BaseColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_CommonDataKinds_Phone with IsBaseColumns::{
  as_base_columns,
}

///|
pub impl IsContactsContract_CommonDataKinds_BaseTypes for ContactsContract_CommonDataKinds_Phone with fn as_contacts_contract_common_data_kinds_base_types(
  self,
) {
  ContactsContract_CommonDataKinds_BaseTypes::from_jobject(self.0)
}

///|
pub extend ContactsContract_CommonDataKinds_Phone with IsContactsContract_CommonDataKinds_BaseTypes::{
  as_contacts_contract_common_data_kinds_base_types,
}

///|
pub impl IsContactsContract_CommonDataKinds_CommonColumns for ContactsContract_CommonDataKinds_Phone with fn as_contacts_contract_common_data_kinds_common_columns(
  self,
) {
  ContactsContract_CommonDataKinds_CommonColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_CommonDataKinds_Phone with IsContactsContract_CommonDataKinds_CommonColumns::{
  as_contacts_contract_common_data_kinds_common_columns,
}

///|
pub impl IsContactsContract_ContactNameColumns for ContactsContract_CommonDataKinds_Phone with fn as_contacts_contract_contact_name_columns(
  self,
) {
  ContactsContract_ContactNameColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_CommonDataKinds_Phone with IsContactsContract_ContactNameColumns::{
  as_contacts_contract_contact_name_columns,
}

///|
pub impl IsContactsContract_ContactOptionsColumns for ContactsContract_CommonDataKinds_Phone with fn as_contacts_contract_contact_options_columns(
  self,
) {
  ContactsContract_ContactOptionsColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_CommonDataKinds_Phone with IsContactsContract_ContactOptionsColumns::{
  as_contacts_contract_contact_options_columns,
}

///|
pub impl IsContactsContract_ContactStatusColumns for ContactsContract_CommonDataKinds_Phone with fn as_contacts_contract_contact_status_columns(
  self,
) {
  ContactsContract_ContactStatusColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_CommonDataKinds_Phone with IsContactsContract_ContactStatusColumns::{
  as_contacts_contract_contact_status_columns,
}

///|
pub impl IsContactsContract_ContactsColumns for ContactsContract_CommonDataKinds_Phone with fn as_contacts_contract_contacts_columns(
  self,
) {
  ContactsContract_ContactsColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_CommonDataKinds_Phone with IsContactsContract_ContactsColumns::{
  as_contacts_contract_contacts_columns,
}

///|
pub impl IsContactsContract_DataColumns for ContactsContract_CommonDataKinds_Phone with fn as_contacts_contract_data_columns(
  self,
) {
  ContactsContract_DataColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_CommonDataKinds_Phone with IsContactsContract_DataColumns::{
  as_contacts_contract_data_columns,
}

///|
pub impl IsContactsContract_DataColumnsWithJoins for ContactsContract_CommonDataKinds_Phone with fn as_contacts_contract_data_columns_with_joins(
  self,
) {
  ContactsContract_DataColumnsWithJoins::from_jobject(self.0)
}

///|
pub extend ContactsContract_CommonDataKinds_Phone with IsContactsContract_DataColumnsWithJoins::{
  as_contacts_contract_data_columns_with_joins,
}

///|
pub impl IsContactsContract_DataUsageStatColumns for ContactsContract_CommonDataKinds_Phone with fn as_contacts_contract_data_usage_stat_columns(
  self,
) {
  ContactsContract_DataUsageStatColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_CommonDataKinds_Phone with IsContactsContract_DataUsageStatColumns::{
  as_contacts_contract_data_usage_stat_columns,
}

///|
pub impl IsContactsContract_RawContactsColumns for ContactsContract_CommonDataKinds_Phone with fn as_contacts_contract_raw_contacts_columns(
  self,
) {
  ContactsContract_RawContactsColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_CommonDataKinds_Phone with IsContactsContract_RawContactsColumns::{
  as_contacts_contract_raw_contacts_columns,
}

///|
pub impl IsContactsContract_StatusColumns for ContactsContract_CommonDataKinds_Phone with fn as_contacts_contract_status_columns(
  self,
) {
  ContactsContract_StatusColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_CommonDataKinds_Phone with IsContactsContract_StatusColumns::{
  as_contacts_contract_status_columns,
}

///|
pub impl @JavaLang.IsObject for ContactsContract_CommonDataKinds_Phone with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContactsContract_CommonDataKinds_Phone with @JavaLang.IsObject::{
  as_object,
}

///|
let f_contacts_contract_common_data_kinds_phone__content_filter_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/ContactsContract$CommonDataKinds$Phone", b"CONTENT_FILTER_URI",
  b"Landroid/net/Uri;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Phone#CONTENT_FILTER_URI>
pub fn ContactsContract_CommonDataKinds_Phone::get_content_filter_uri() -> @AndroidNet.Uri? {
  match
    f_contacts_contract_common_data_kinds_phone__content_filter_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Phone#CONTENT_ITEM_TYPE>
pub const ContactsContract_CommonDataKinds_Phone_CONTENT_ITEM_TYPE : String = "vnd.android.cursor.item/phone_v2"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Phone#CONTENT_TYPE>
pub const ContactsContract_CommonDataKinds_Phone_CONTENT_TYPE : String = "vnd.android.cursor.dir/phone_v2"

///|
let f_contacts_contract_common_data_kinds_phone__content_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/ContactsContract$CommonDataKinds$Phone", b"CONTENT_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Phone#CONTENT_URI>
pub fn ContactsContract_CommonDataKinds_Phone::get_content_uri() -> @AndroidNet.Uri? {
  match
    f_contacts_contract_common_data_kinds_phone__content_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let f_contacts_contract_common_data_kinds_phone__enterprise_content_filter_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/ContactsContract$CommonDataKinds$Phone", b"ENTERPRISE_CONTENT_FILTER_URI",
  b"Landroid/net/Uri;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Phone#ENTERPRISE_CONTENT_FILTER_URI>
pub fn ContactsContract_CommonDataKinds_Phone::get_enterprise_content_filter_uri() -> @AndroidNet.Uri? {
  match
    f_contacts_contract_common_data_kinds_phone__enterprise_content_filter_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let f_contacts_contract_common_data_kinds_phone__enterprise_content_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/ContactsContract$CommonDataKinds$Phone", b"ENTERPRISE_CONTENT_URI",
  b"Landroid/net/Uri;", true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Phone#ENTERPRISE_CONTENT_URI>
pub fn ContactsContract_CommonDataKinds_Phone::get_enterprise_content_uri() -> @AndroidNet.Uri raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match
    f_contacts_contract_common_data_kinds_phone__enterprise_content_uri.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidNet.Uri::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidNet.Uri::from_jobject(obj)
  }
}

///|
pub fn ContactsContract_CommonDataKinds_Phone::enterprise_content_uri_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Phone#EXTRA_ADDRESS_BOOK_INDEX>
pub const ContactsContract_CommonDataKinds_Phone_EXTRA_ADDRESS_BOOK_INDEX : String = "android.provider.extra.ADDRESS_BOOK_INDEX"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Phone#EXTRA_ADDRESS_BOOK_INDEX_COUNTS>
pub const ContactsContract_CommonDataKinds_Phone_EXTRA_ADDRESS_BOOK_INDEX_COUNTS : String = "android.provider.extra.ADDRESS_BOOK_INDEX_COUNTS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Phone#EXTRA_ADDRESS_BOOK_INDEX_TITLES>
pub const ContactsContract_CommonDataKinds_Phone_EXTRA_ADDRESS_BOOK_INDEX_TITLES : String = "android.provider.extra.ADDRESS_BOOK_INDEX_TITLES"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Phone#NORMALIZED_NUMBER>
pub const ContactsContract_CommonDataKinds_Phone_NORMALIZED_NUMBER : String = "data4"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Phone#NUMBER>
pub const ContactsContract_CommonDataKinds_Phone_NUMBER : String = "data1"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Phone#SEARCH_DISPLAY_NAME_KEY>
pub const ContactsContract_CommonDataKinds_Phone_SEARCH_DISPLAY_NAME_KEY : String = "search_display_name"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Phone#SEARCH_PHONE_NUMBER_KEY>
pub const ContactsContract_CommonDataKinds_Phone_SEARCH_PHONE_NUMBER_KEY : String = "search_phone_number"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Phone#TYPE_ASSISTANT>
pub const ContactsContract_CommonDataKinds_Phone_TYPE_ASSISTANT : Int32 = 19

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Phone#TYPE_CALLBACK>
pub const ContactsContract_CommonDataKinds_Phone_TYPE_CALLBACK : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Phone#TYPE_CAR>
pub const ContactsContract_CommonDataKinds_Phone_TYPE_CAR : Int32 = 9

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Phone#TYPE_COMPANY_MAIN>
pub const ContactsContract_CommonDataKinds_Phone_TYPE_COMPANY_MAIN : Int32 = 10

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Phone#TYPE_FAX_HOME>
pub const ContactsContract_CommonDataKinds_Phone_TYPE_FAX_HOME : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Phone#TYPE_FAX_WORK>
pub const ContactsContract_CommonDataKinds_Phone_TYPE_FAX_WORK : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Phone#TYPE_HOME>
pub const ContactsContract_CommonDataKinds_Phone_TYPE_HOME : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Phone#TYPE_ISDN>
pub const ContactsContract_CommonDataKinds_Phone_TYPE_ISDN : Int32 = 11

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Phone#TYPE_MAIN>
pub const ContactsContract_CommonDataKinds_Phone_TYPE_MAIN : Int32 = 12

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Phone#TYPE_MMS>
pub const ContactsContract_CommonDataKinds_Phone_TYPE_MMS : Int32 = 20

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Phone#TYPE_MOBILE>
pub const ContactsContract_CommonDataKinds_Phone_TYPE_MOBILE : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Phone#TYPE_OTHER>
pub const ContactsContract_CommonDataKinds_Phone_TYPE_OTHER : Int32 = 7

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Phone#TYPE_OTHER_FAX>
pub const ContactsContract_CommonDataKinds_Phone_TYPE_OTHER_FAX : Int32 = 13

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Phone#TYPE_PAGER>
pub const ContactsContract_CommonDataKinds_Phone_TYPE_PAGER : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Phone#TYPE_RADIO>
pub const ContactsContract_CommonDataKinds_Phone_TYPE_RADIO : Int32 = 14

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Phone#TYPE_TELEX>
pub const ContactsContract_CommonDataKinds_Phone_TYPE_TELEX : Int32 = 15

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Phone#TYPE_TTY_TDD>
pub const ContactsContract_CommonDataKinds_Phone_TYPE_TTY_TDD : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Phone#TYPE_WORK>
pub const ContactsContract_CommonDataKinds_Phone_TYPE_WORK : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Phone#TYPE_WORK_MOBILE>
pub const ContactsContract_CommonDataKinds_Phone_TYPE_WORK_MOBILE : Int32 = 17

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Phone#TYPE_WORK_PAGER>
pub const ContactsContract_CommonDataKinds_Phone_TYPE_WORK_PAGER : Int32 = 18

///|
let m_contacts_contract_common_data_kinds_phone__get_type_label : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/ContactsContract$CommonDataKinds$Phone", b"getTypeLabel", b"(Landroid/content/res/Resources;ILjava/lang/CharSequence;)Ljava/lang/CharSequence;",
  true,
)

///|
/// Return a `CharSequence` that best describes the given type, possibly substituting the given `#LABEL` value for `#TYPE_CUSTOM`.
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Phone#getTypeLabel(android.content.res.Resources,%20int,%20java.lang.CharSequence)>
pub fn[T0 : @AndroidContentRes.IsResources, T2 : @JavaLang.ToCharSequence] ContactsContract_CommonDataKinds_Phone::get_type_label(
  res : T0,
  type_ : Int32,
  label : T2,
) -> @JavaLang.CharSequence? {
  let args = m_contacts_contract_common_data_kinds_phone__get_type_label.borrow_args(
    3,
  )
  let held0 = res.as_resources().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, type_)
  let held2 = label.to_char_sequence()
  args.set_obj(2, held2)
  let value = m_contacts_contract_common_data_kinds_phone__get_type_label.invoke_static_obj(
    args,
  )
  m_contacts_contract_common_data_kinds_phone__get_type_label.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_contacts_contract_common_data_kinds_phone__get_type_label_resource : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/ContactsContract$CommonDataKinds$Phone", b"getTypeLabelResource",
  b"(I)I", true,
)

///|
/// Return the string resource that best describes the given `#TYPE`.
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Phone#getTypeLabelResource(int)>
pub fn ContactsContract_CommonDataKinds_Phone::get_type_label_resource(
  type_ : Int32,
) -> Int32 {
  let args = m_contacts_contract_common_data_kinds_phone__get_type_label_resource.borrow_args(
    1,
  )
  args.set_i32(0, type_)
  let value = m_contacts_contract_common_data_kinds_phone__get_type_label_resource.invoke_static_i32(
    args,
  )
  m_contacts_contract_common_data_kinds_phone__get_type_label_resource.release_args()
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] ContactsContract_CommonDataKinds_Phone::cast(
  obj : T,
) -> ContactsContract_CommonDataKinds_Phone? {
  @JniRuntime.cast(obj.as_jobject())
}
