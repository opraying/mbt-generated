///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.GroupMembership>
/// java: android.provider.Contacts$GroupMembership
pub struct Contacts_GroupMembership(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Contacts_GroupMembership with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Contacts_GroupMembership with fn from_jobject(
  obj,
) {
  Contacts_GroupMembership(obj)
}

///|
pub impl @JniRuntime.JavaObject for Contacts_GroupMembership with fn static_class_name() {
  Some(b"android/provider/Contacts$GroupMembership")
}

///|
pub impl Eq for Contacts_GroupMembership with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Contacts_GroupMembership with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Contacts_GroupMembership with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Contacts_GroupMembership with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Contacts_GroupMembership with Eq::{equal, not_equal}

///|
pub extend Contacts_GroupMembership with Hash::{hash_combine, hash}

///|
pub extend Contacts_GroupMembership with Show::{output, to_string}

///|
pub impl @debug.Debug for Contacts_GroupMembership with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Contacts_GroupMembership",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Contacts_GroupMembership with @debug.Debug::{to_repr}

///|
pub(open) trait IsContacts_GroupMembership {
  fn as_contacts_group_membership(Self) -> Contacts_GroupMembership
}

///|
pub impl IsContacts_GroupMembership for Contacts_GroupMembership with fn as_contacts_group_membership(
  self,
) {
  self
}

///|
pub extend Contacts_GroupMembership with IsContacts_GroupMembership::{
  as_contacts_group_membership,
}

///|
pub impl IsBaseColumns for Contacts_GroupMembership with fn as_base_columns(
  self,
) {
  BaseColumns::from_jobject(self.0)
}

///|
pub extend Contacts_GroupMembership with IsBaseColumns::{as_base_columns}

///|
pub impl IsContacts_GroupsColumns for Contacts_GroupMembership with fn as_contacts_groups_columns(
  self,
) {
  Contacts_GroupsColumns::from_jobject(self.0)
}

///|
pub extend Contacts_GroupMembership with IsContacts_GroupsColumns::{
  as_contacts_groups_columns,
}

///|
pub impl @JavaLang.IsObject for Contacts_GroupMembership with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Contacts_GroupMembership with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.GroupMembership#CONTENT_DIRECTORY>
pub const Contacts_GroupMembership_CONTENT_DIRECTORY : String = "groupmembership"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.GroupMembership#CONTENT_ITEM_TYPE>
pub const Contacts_GroupMembership_CONTENT_ITEM_TYPE : String = "vnd.android.cursor.item/contactsgroupmembership"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.GroupMembership#CONTENT_TYPE>
pub const Contacts_GroupMembership_CONTENT_TYPE : String = "vnd.android.cursor.dir/contactsgroupmembership"

///|
let f_contacts_group_membership__content_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/Contacts$GroupMembership", b"CONTENT_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.GroupMembership#CONTENT_URI>
pub fn Contacts_GroupMembership::get_content_uri() -> @AndroidNet.Uri? {
  match f_contacts_group_membership__content_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.GroupMembership#DEFAULT_SORT_ORDER>
pub const Contacts_GroupMembership_DEFAULT_SORT_ORDER : String = "group_id ASC"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.GroupMembership#GROUP_ID>
pub const Contacts_GroupMembership_GROUP_ID : String = "group_id"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.GroupMembership#GROUP_SYNC_ACCOUNT>
pub const Contacts_GroupMembership_GROUP_SYNC_ACCOUNT : String = "group_sync_account"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.GroupMembership#GROUP_SYNC_ACCOUNT_TYPE>
pub const Contacts_GroupMembership_GROUP_SYNC_ACCOUNT_TYPE : String = "group_sync_account_type"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.GroupMembership#GROUP_SYNC_ID>
pub const Contacts_GroupMembership_GROUP_SYNC_ID : String = "group_sync_id"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.GroupMembership#PERSON_ID>
pub const Contacts_GroupMembership_PERSON_ID : String = "person"

///|
let f_contacts_group_membership__raw_content_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/Contacts$GroupMembership", b"RAW_CONTENT_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.GroupMembership#RAW_CONTENT_URI>
pub fn Contacts_GroupMembership::get_raw_content_uri() -> @AndroidNet.Uri? {
  match f_contacts_group_membership__raw_content_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Contacts_GroupMembership::cast(
  obj : T,
) -> Contacts_GroupMembership? {
  @JniRuntime.cast(obj.as_jobject())
}
