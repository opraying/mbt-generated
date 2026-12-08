///|
/// This table contains the groups for an account.
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.Groups>
/// java: android.provider.Contacts$Groups
pub struct Contacts_Groups(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Contacts_Groups with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Contacts_Groups with fn from_jobject(obj) {
  Contacts_Groups(obj)
}

///|
pub impl @JniRuntime.JavaObject for Contacts_Groups with fn static_class_name() {
  Some(b"android/provider/Contacts$Groups")
}

///|
pub impl Eq for Contacts_Groups with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Contacts_Groups with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Contacts_Groups with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Contacts_Groups with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Contacts_Groups with Eq::{equal, not_equal}

///|
pub extend Contacts_Groups with Hash::{hash_combine, hash}

///|
pub extend Contacts_Groups with Show::{output, to_string}

///|
pub impl @debug.Debug for Contacts_Groups with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Contacts_Groups",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Contacts_Groups with @debug.Debug::{to_repr}

///|
pub(open) trait IsContacts_Groups {
  fn as_contacts_groups(Self) -> Contacts_Groups
}

///|
pub impl IsContacts_Groups for Contacts_Groups with fn as_contacts_groups(self) {
  self
}

///|
pub extend Contacts_Groups with IsContacts_Groups::{as_contacts_groups}

///|
pub impl IsBaseColumns for Contacts_Groups with fn as_base_columns(self) {
  BaseColumns::from_jobject(self.0)
}

///|
pub extend Contacts_Groups with IsBaseColumns::{as_base_columns}

///|
pub impl IsContacts_GroupsColumns for Contacts_Groups with fn as_contacts_groups_columns(
  self,
) {
  Contacts_GroupsColumns::from_jobject(self.0)
}

///|
pub extend Contacts_Groups with IsContacts_GroupsColumns::{
  as_contacts_groups_columns,
}

///|
pub impl @JavaLang.IsObject for Contacts_Groups with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Contacts_Groups with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.Groups#CONTENT_ITEM_TYPE>
pub const Contacts_Groups_CONTENT_ITEM_TYPE : String = "vnd.android.cursor.item/contactsgroup"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.Groups#CONTENT_TYPE>
pub const Contacts_Groups_CONTENT_TYPE : String = "vnd.android.cursor.dir/contactsgroup"

///|
let f_contacts_groups__content_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/Contacts$Groups", b"CONTENT_URI", b"Landroid/net/Uri;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.Groups#CONTENT_URI>
pub fn Contacts_Groups::get_content_uri() -> @AndroidNet.Uri? {
  match f_contacts_groups__content_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.Groups#DEFAULT_SORT_ORDER>
pub const Contacts_Groups_DEFAULT_SORT_ORDER : String = "name ASC"

///|
let f_contacts_groups__deleted_content_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/Contacts$Groups", b"DELETED_CONTENT_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.Groups#DELETED_CONTENT_URI>
pub fn Contacts_Groups::get_deleted_content_uri() -> @AndroidNet.Uri? {
  match f_contacts_groups__deleted_content_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.Groups#GROUP_ANDROID_STARRED>
pub const Contacts_Groups_GROUP_ANDROID_STARRED : String = "Starred in Android"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.Groups#GROUP_MY_CONTACTS>
pub const Contacts_Groups_GROUP_MY_CONTACTS : String = "Contacts"

///|
pub fn[T : @JniRuntime.JavaObject] Contacts_Groups::cast(
  obj : T,
) -> Contacts_Groups? {
  @JniRuntime.cast(obj.as_jobject())
}
