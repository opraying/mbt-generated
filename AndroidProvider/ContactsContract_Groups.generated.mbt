///|
/// Constants for the groups table.
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Groups>
/// java: android.provider.ContactsContract$Groups
pub struct ContactsContract_Groups(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContactsContract_Groups with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_Groups with fn from_jobject(
  obj,
) {
  ContactsContract_Groups(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_Groups with fn static_class_name() {
  Some(b"android/provider/ContactsContract$Groups")
}

///|
pub impl Eq for ContactsContract_Groups with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ContactsContract_Groups with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContactsContract_Groups with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContactsContract_Groups with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContactsContract_Groups with Eq::{equal, not_equal}

///|
pub extend ContactsContract_Groups with Hash::{hash_combine, hash}

///|
pub extend ContactsContract_Groups with Show::{output, to_string}

///|
pub impl @debug.Debug for ContactsContract_Groups with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ContactsContract_Groups",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContactsContract_Groups with @debug.Debug::{to_repr}

///|
pub(open) trait IsContactsContract_Groups {
  fn as_contacts_contract_groups(Self) -> ContactsContract_Groups
}

///|
pub impl IsContactsContract_Groups for ContactsContract_Groups with fn as_contacts_contract_groups(
  self,
) {
  self
}

///|
pub extend ContactsContract_Groups with IsContactsContract_Groups::{
  as_contacts_contract_groups,
}

///|
pub impl IsBaseColumns for ContactsContract_Groups with fn as_base_columns(self) {
  BaseColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_Groups with IsBaseColumns::{as_base_columns}

///|
pub impl IsContactsContract_BaseSyncColumns for ContactsContract_Groups with fn as_contacts_contract_base_sync_columns(
  self,
) {
  ContactsContract_BaseSyncColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_Groups with IsContactsContract_BaseSyncColumns::{
  as_contacts_contract_base_sync_columns,
}

///|
pub impl IsContactsContract_GroupsColumns for ContactsContract_Groups with fn as_contacts_contract_groups_columns(
  self,
) {
  ContactsContract_GroupsColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_Groups with IsContactsContract_GroupsColumns::{
  as_contacts_contract_groups_columns,
}

///|
pub impl IsContactsContract_SyncColumns for ContactsContract_Groups with fn as_contacts_contract_sync_columns(
  self,
) {
  ContactsContract_SyncColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_Groups with IsContactsContract_SyncColumns::{
  as_contacts_contract_sync_columns,
}

///|
pub impl @JavaLang.IsObject for ContactsContract_Groups with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContactsContract_Groups with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Groups#CONTENT_ITEM_TYPE>
pub const ContactsContract_Groups_CONTENT_ITEM_TYPE : String = "vnd.android.cursor.item/group"

///|
let f_contacts_contract_groups__content_summary_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/ContactsContract$Groups", b"CONTENT_SUMMARY_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Groups#CONTENT_SUMMARY_URI>
pub fn ContactsContract_Groups::get_content_summary_uri() -> @AndroidNet.Uri? {
  match f_contacts_contract_groups__content_summary_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Groups#CONTENT_TYPE>
pub const ContactsContract_Groups_CONTENT_TYPE : String = "vnd.android.cursor.dir/group"

///|
let f_contacts_contract_groups__content_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/ContactsContract$Groups", b"CONTENT_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Groups#CONTENT_URI>
pub fn ContactsContract_Groups::get_content_uri() -> @AndroidNet.Uri? {
  match f_contacts_contract_groups__content_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_contacts_contract_groups__new_entity_iterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/ContactsContract$Groups", b"newEntityIterator", b"(Landroid/database/Cursor;)Landroid/content/EntityIterator;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Groups#newEntityIterator(android.database.Cursor)>
pub fn[T : @AndroidDatabase.IsCursor] ContactsContract_Groups::new_entity_iterator(
  cursor : T,
) -> @AndroidContent.EntityIterator? {
  let value = m_contacts_contract_groups__new_entity_iterator.invoke_static_obj_obj(
    cursor.as_cursor().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.EntityIterator::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ContactsContract_Groups::cast(
  obj : T,
) -> ContactsContract_Groups? {
  @JniRuntime.cast(obj.as_jobject())
}
