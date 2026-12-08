///|
/// Constants for the data table, which contains data points tied to a raw contact.
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Data>
/// java: android.provider.ContactsContract$Data
pub struct ContactsContract_Data(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContactsContract_Data with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_Data with fn from_jobject(
  obj,
) {
  ContactsContract_Data(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_Data with fn static_class_name() {
  Some(b"android/provider/ContactsContract$Data")
}

///|
pub impl Eq for ContactsContract_Data with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ContactsContract_Data with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContactsContract_Data with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContactsContract_Data with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContactsContract_Data with Eq::{equal, not_equal}

///|
pub extend ContactsContract_Data with Hash::{hash_combine, hash}

///|
pub extend ContactsContract_Data with Show::{output, to_string}

///|
pub impl @debug.Debug for ContactsContract_Data with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ContactsContract_Data",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContactsContract_Data with @debug.Debug::{to_repr}

///|
pub(open) trait IsContactsContract_Data {
  fn as_contacts_contract_data(Self) -> ContactsContract_Data
}

///|
pub impl IsContactsContract_Data for ContactsContract_Data with fn as_contacts_contract_data(
  self,
) {
  self
}

///|
pub extend ContactsContract_Data with IsContactsContract_Data::{
  as_contacts_contract_data,
}

///|
pub impl IsBaseColumns for ContactsContract_Data with fn as_base_columns(self) {
  BaseColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_Data with IsBaseColumns::{as_base_columns}

///|
pub impl IsContactsContract_ContactNameColumns for ContactsContract_Data with fn as_contacts_contract_contact_name_columns(
  self,
) {
  ContactsContract_ContactNameColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_Data with IsContactsContract_ContactNameColumns::{
  as_contacts_contract_contact_name_columns,
}

///|
pub impl IsContactsContract_ContactOptionsColumns for ContactsContract_Data with fn as_contacts_contract_contact_options_columns(
  self,
) {
  ContactsContract_ContactOptionsColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_Data with IsContactsContract_ContactOptionsColumns::{
  as_contacts_contract_contact_options_columns,
}

///|
pub impl IsContactsContract_ContactStatusColumns for ContactsContract_Data with fn as_contacts_contract_contact_status_columns(
  self,
) {
  ContactsContract_ContactStatusColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_Data with IsContactsContract_ContactStatusColumns::{
  as_contacts_contract_contact_status_columns,
}

///|
pub impl IsContactsContract_ContactsColumns for ContactsContract_Data with fn as_contacts_contract_contacts_columns(
  self,
) {
  ContactsContract_ContactsColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_Data with IsContactsContract_ContactsColumns::{
  as_contacts_contract_contacts_columns,
}

///|
pub impl IsContactsContract_DataColumns for ContactsContract_Data with fn as_contacts_contract_data_columns(
  self,
) {
  ContactsContract_DataColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_Data with IsContactsContract_DataColumns::{
  as_contacts_contract_data_columns,
}

///|
pub impl IsContactsContract_DataColumnsWithJoins for ContactsContract_Data with fn as_contacts_contract_data_columns_with_joins(
  self,
) {
  ContactsContract_DataColumnsWithJoins::from_jobject(self.0)
}

///|
pub extend ContactsContract_Data with IsContactsContract_DataColumnsWithJoins::{
  as_contacts_contract_data_columns_with_joins,
}

///|
pub impl IsContactsContract_DataUsageStatColumns for ContactsContract_Data with fn as_contacts_contract_data_usage_stat_columns(
  self,
) {
  ContactsContract_DataUsageStatColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_Data with IsContactsContract_DataUsageStatColumns::{
  as_contacts_contract_data_usage_stat_columns,
}

///|
pub impl IsContactsContract_RawContactsColumns for ContactsContract_Data with fn as_contacts_contract_raw_contacts_columns(
  self,
) {
  ContactsContract_RawContactsColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_Data with IsContactsContract_RawContactsColumns::{
  as_contacts_contract_raw_contacts_columns,
}

///|
pub impl IsContactsContract_StatusColumns for ContactsContract_Data with fn as_contacts_contract_status_columns(
  self,
) {
  ContactsContract_StatusColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_Data with IsContactsContract_StatusColumns::{
  as_contacts_contract_status_columns,
}

///|
pub impl @JavaLang.IsObject for ContactsContract_Data with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContactsContract_Data with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Data#CONTENT_TYPE>
pub const ContactsContract_Data_CONTENT_TYPE : String = "vnd.android.cursor.dir/data"

///|
let f_contacts_contract_data__content_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/ContactsContract$Data", b"CONTENT_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Data#CONTENT_URI>
pub fn ContactsContract_Data::get_content_uri() -> @AndroidNet.Uri? {
  match f_contacts_contract_data__content_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Data#EXTRA_ADDRESS_BOOK_INDEX>
pub const ContactsContract_Data_EXTRA_ADDRESS_BOOK_INDEX : String = "android.provider.extra.ADDRESS_BOOK_INDEX"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Data#EXTRA_ADDRESS_BOOK_INDEX_COUNTS>
pub const ContactsContract_Data_EXTRA_ADDRESS_BOOK_INDEX_COUNTS : String = "android.provider.extra.ADDRESS_BOOK_INDEX_COUNTS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Data#EXTRA_ADDRESS_BOOK_INDEX_TITLES>
pub const ContactsContract_Data_EXTRA_ADDRESS_BOOK_INDEX_TITLES : String = "android.provider.extra.ADDRESS_BOOK_INDEX_TITLES"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Data#VISIBLE_CONTACTS_ONLY>
pub const ContactsContract_Data_VISIBLE_CONTACTS_ONLY : String = "visible_contacts_only"

///|
let m_contacts_contract_data__get_contact_lookup_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/ContactsContract$Data", b"getContactLookupUri", b"(Landroid/content/ContentResolver;Landroid/net/Uri;)Landroid/net/Uri;",
  true,
)

///|
/// Build a `android.provider.ContactsContract.Contacts#CONTENT_LOOKUP_URI` style `Uri` for the parent `android.provider.ContactsContract.Contacts` entry of the given `ContactsContract.Data`
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Data#getContactLookupUri(android.content.ContentResolver,%20android.net.Uri)>
pub fn[T0 : @AndroidContent.IsContentResolver, T1 : @AndroidNet.IsUri] ContactsContract_Data::get_contact_lookup_uri(
  resolver : T0,
  data_uri : T1,
) -> @AndroidNet.Uri? {
  let args = m_contacts_contract_data__get_contact_lookup_uri.borrow_args(2)
  let held0 = resolver.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  let held1 = data_uri.as_uri().as_jobject()
  args.set_obj(1, held1)
  let value = m_contacts_contract_data__get_contact_lookup_uri.invoke_static_obj(
    args,
  )
  m_contacts_contract_data__get_contact_lookup_uri.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ContactsContract_Data::cast(
  obj : T,
) -> ContactsContract_Data? {
  @JniRuntime.cast(obj.as_jobject())
}
