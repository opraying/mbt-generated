///|
/// Constants for the raw contacts table, which contains one row of contact information for each person in each synced account.
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.RawContacts>
/// java: android.provider.ContactsContract$RawContacts
pub struct ContactsContract_RawContacts(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContactsContract_RawContacts with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_RawContacts with fn from_jobject(
  obj,
) {
  ContactsContract_RawContacts(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_RawContacts with fn static_class_name() {
  Some(b"android/provider/ContactsContract$RawContacts")
}

///|
pub impl Eq for ContactsContract_RawContacts with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ContactsContract_RawContacts with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContactsContract_RawContacts with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContactsContract_RawContacts with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContactsContract_RawContacts with Eq::{equal, not_equal}

///|
pub extend ContactsContract_RawContacts with Hash::{hash_combine, hash}

///|
pub extend ContactsContract_RawContacts with Show::{output, to_string}

///|
pub impl @debug.Debug for ContactsContract_RawContacts with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ContactsContract_RawContacts",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContactsContract_RawContacts with @debug.Debug::{to_repr}

///|
pub(open) trait IsContactsContract_RawContacts {
  fn as_contacts_contract_raw_contacts(Self) -> ContactsContract_RawContacts
}

///|
pub impl IsContactsContract_RawContacts for ContactsContract_RawContacts with fn as_contacts_contract_raw_contacts(
  self,
) {
  self
}

///|
pub extend ContactsContract_RawContacts with IsContactsContract_RawContacts::{
  as_contacts_contract_raw_contacts,
}

///|
pub impl IsBaseColumns for ContactsContract_RawContacts with fn as_base_columns(
  self,
) {
  BaseColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_RawContacts with IsBaseColumns::{as_base_columns}

///|
pub impl IsContactsContract_BaseSyncColumns for ContactsContract_RawContacts with fn as_contacts_contract_base_sync_columns(
  self,
) {
  ContactsContract_BaseSyncColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_RawContacts with IsContactsContract_BaseSyncColumns::{
  as_contacts_contract_base_sync_columns,
}

///|
pub impl IsContactsContract_ContactNameColumns for ContactsContract_RawContacts with fn as_contacts_contract_contact_name_columns(
  self,
) {
  ContactsContract_ContactNameColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_RawContacts with IsContactsContract_ContactNameColumns::{
  as_contacts_contract_contact_name_columns,
}

///|
pub impl IsContactsContract_ContactOptionsColumns for ContactsContract_RawContacts with fn as_contacts_contract_contact_options_columns(
  self,
) {
  ContactsContract_ContactOptionsColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_RawContacts with IsContactsContract_ContactOptionsColumns::{
  as_contacts_contract_contact_options_columns,
}

///|
pub impl IsContactsContract_RawContactsColumns for ContactsContract_RawContacts with fn as_contacts_contract_raw_contacts_columns(
  self,
) {
  ContactsContract_RawContactsColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_RawContacts with IsContactsContract_RawContactsColumns::{
  as_contacts_contract_raw_contacts_columns,
}

///|
pub impl IsContactsContract_SyncColumns for ContactsContract_RawContacts with fn as_contacts_contract_sync_columns(
  self,
) {
  ContactsContract_SyncColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_RawContacts with IsContactsContract_SyncColumns::{
  as_contacts_contract_sync_columns,
}

///|
pub impl @JavaLang.IsObject for ContactsContract_RawContacts with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContactsContract_RawContacts with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.RawContacts#AGGREGATION_MODE_DEFAULT>
pub const ContactsContract_RawContacts_AGGREGATION_MODE_DEFAULT : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.RawContacts#AGGREGATION_MODE_DISABLED>
pub const ContactsContract_RawContacts_AGGREGATION_MODE_DISABLED : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.RawContacts#AGGREGATION_MODE_IMMEDIATE>
pub const ContactsContract_RawContacts_AGGREGATION_MODE_IMMEDIATE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.RawContacts#AGGREGATION_MODE_SUSPENDED>
pub const ContactsContract_RawContacts_AGGREGATION_MODE_SUSPENDED : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.RawContacts#CONTENT_ITEM_TYPE>
pub const ContactsContract_RawContacts_CONTENT_ITEM_TYPE : String = "vnd.android.cursor.item/raw_contact"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.RawContacts#CONTENT_TYPE>
pub const ContactsContract_RawContacts_CONTENT_TYPE : String = "vnd.android.cursor.dir/raw_contact"

///|
let f_contacts_contract_raw_contacts__content_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/ContactsContract$RawContacts", b"CONTENT_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.RawContacts#CONTENT_URI>
pub fn ContactsContract_RawContacts::get_content_uri() -> @AndroidNet.Uri? {
  match f_contacts_contract_raw_contacts__content_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_contacts_contract_raw_contacts__get_contact_lookup_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/ContactsContract$RawContacts", b"getContactLookupUri", b"(Landroid/content/ContentResolver;Landroid/net/Uri;)Landroid/net/Uri;",
  true,
)

///|
/// Build a `android.provider.ContactsContract.Contacts#CONTENT_LOOKUP_URI` style `Uri` for the parent `android.provider.ContactsContract.Contacts` entry of the given `RawContacts` entry.
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.RawContacts#getContactLookupUri(android.content.ContentResolver,%20android.net.Uri)>
pub fn[T0 : @AndroidContent.IsContentResolver, T1 : @AndroidNet.IsUri] ContactsContract_RawContacts::get_contact_lookup_uri(
  resolver : T0,
  raw_contact_uri : T1,
) -> @AndroidNet.Uri? {
  let args = m_contacts_contract_raw_contacts__get_contact_lookup_uri.borrow_args(
    2,
  )
  let held0 = resolver.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  let held1 = raw_contact_uri.as_uri().as_jobject()
  args.set_obj(1, held1)
  let value = m_contacts_contract_raw_contacts__get_contact_lookup_uri.invoke_static_obj(
    args,
  )
  m_contacts_contract_raw_contacts__get_contact_lookup_uri.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_contacts_contract_raw_contacts__get_local_account_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/ContactsContract$RawContacts", b"getLocalAccountName", b"(Landroid/content/Context;)Ljava/lang/String;",
  true,
)

///|
/// The default value used for `#ACCOUNT_NAME` of raw contacts when they are inserted without a value for this column.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.RawContacts#getLocalAccountName(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] ContactsContract_RawContacts::get_local_account_name(
  context : T,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_contacts_contract_raw_contacts__get_local_account_name.invoke_static_string_obj(
    context.as_context().as_jobject(),
  )
  value
}

///|
pub fn ContactsContract_RawContacts::get_local_account_name_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_contacts_contract_raw_contacts__get_local_account_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/ContactsContract$RawContacts", b"getLocalAccountType", b"(Landroid/content/Context;)Ljava/lang/String;",
  true,
)

///|
/// The default value used for `#ACCOUNT_TYPE` of raw contacts when they are inserted without a value for this column.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.RawContacts#getLocalAccountType(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] ContactsContract_RawContacts::get_local_account_type(
  context : T,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_contacts_contract_raw_contacts__get_local_account_type.invoke_static_string_obj(
    context.as_context().as_jobject(),
  )
  value
}

///|
pub fn ContactsContract_RawContacts::get_local_account_type_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_contacts_contract_raw_contacts__new_entity_iterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/ContactsContract$RawContacts", b"newEntityIterator", b"(Landroid/database/Cursor;)Landroid/content/EntityIterator;",
  true,
)

///|
/// TODO: javadoc
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.RawContacts#newEntityIterator(android.database.Cursor)>
pub fn[T : @AndroidDatabase.IsCursor] ContactsContract_RawContacts::new_entity_iterator(
  cursor : T,
) -> @AndroidContent.EntityIterator? {
  let value = m_contacts_contract_raw_contacts__new_entity_iterator.invoke_static_obj_obj(
    cursor.as_cursor().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.EntityIterator::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ContactsContract_RawContacts::cast(
  obj : T,
) -> ContactsContract_RawContacts? {
  @JniRuntime.cast(obj.as_jobject())
}
