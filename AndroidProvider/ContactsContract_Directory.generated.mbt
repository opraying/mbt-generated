///|
/// A Directory represents a contacts corpus, e.g.
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Directory>
/// java: android.provider.ContactsContract$Directory
pub struct ContactsContract_Directory(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContactsContract_Directory with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_Directory with fn from_jobject(
  obj,
) {
  ContactsContract_Directory(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_Directory with fn static_class_name() {
  Some(b"android/provider/ContactsContract$Directory")
}

///|
pub impl Eq for ContactsContract_Directory with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ContactsContract_Directory with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContactsContract_Directory with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContactsContract_Directory with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContactsContract_Directory with Eq::{equal, not_equal}

///|
pub extend ContactsContract_Directory with Hash::{hash_combine, hash}

///|
pub extend ContactsContract_Directory with Show::{output, to_string}

///|
pub impl @debug.Debug for ContactsContract_Directory with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ContactsContract_Directory",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContactsContract_Directory with @debug.Debug::{to_repr}

///|
pub(open) trait IsContactsContract_Directory {
  fn as_contacts_contract_directory(Self) -> ContactsContract_Directory
}

///|
pub impl IsContactsContract_Directory for ContactsContract_Directory with fn as_contacts_contract_directory(
  self,
) {
  self
}

///|
pub extend ContactsContract_Directory with IsContactsContract_Directory::{
  as_contacts_contract_directory,
}

///|
pub impl IsBaseColumns for ContactsContract_Directory with fn as_base_columns(
  self,
) {
  BaseColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_Directory with IsBaseColumns::{as_base_columns}

///|
pub impl @JavaLang.IsObject for ContactsContract_Directory with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContactsContract_Directory with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Directory#ACCOUNT_NAME>
pub const ContactsContract_Directory_ACCOUNT_NAME : String = "accountName"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Directory#ACCOUNT_TYPE>
pub const ContactsContract_Directory_ACCOUNT_TYPE : String = "accountType"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Directory#CALLER_PACKAGE_PARAM_KEY>
pub const ContactsContract_Directory_CALLER_PACKAGE_PARAM_KEY : String = "callerPackage"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Directory#CONTENT_ITEM_TYPE>
pub const ContactsContract_Directory_CONTENT_ITEM_TYPE : String = "vnd.android.cursor.item/contact_directory"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Directory#CONTENT_TYPE>
pub const ContactsContract_Directory_CONTENT_TYPE : String = "vnd.android.cursor.dir/contact_directories"

///|
let f_contacts_contract_directory__content_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/ContactsContract$Directory", b"CONTENT_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Directory#CONTENT_URI>
pub fn ContactsContract_Directory::get_content_uri() -> @AndroidNet.Uri? {
  match f_contacts_contract_directory__content_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Directory#DEFAULT>
pub const ContactsContract_Directory_DEFAULT : Int64 = 0L

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Directory#DIRECTORY_AUTHORITY>
pub const ContactsContract_Directory_DIRECTORY_AUTHORITY : String = "authority"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Directory#DISPLAY_NAME>
pub const ContactsContract_Directory_DISPLAY_NAME : String = "displayName"

///|
let f_contacts_contract_directory__enterprise_content_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/ContactsContract$Directory", b"ENTERPRISE_CONTENT_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Directory#ENTERPRISE_CONTENT_URI>
pub fn ContactsContract_Directory::get_enterprise_content_uri() -> @AndroidNet.Uri? {
  match f_contacts_contract_directory__enterprise_content_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Directory#ENTERPRISE_DEFAULT>
pub const ContactsContract_Directory_ENTERPRISE_DEFAULT : Int64 = 1000000000L

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Directory#ENTERPRISE_LOCAL_INVISIBLE>
pub const ContactsContract_Directory_ENTERPRISE_LOCAL_INVISIBLE : Int64 = 1000000001L

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Directory#EXPORT_SUPPORT>
pub const ContactsContract_Directory_EXPORT_SUPPORT : String = "exportSupport"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Directory#EXPORT_SUPPORT_ANY_ACCOUNT>
pub const ContactsContract_Directory_EXPORT_SUPPORT_ANY_ACCOUNT : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Directory#EXPORT_SUPPORT_NONE>
pub const ContactsContract_Directory_EXPORT_SUPPORT_NONE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Directory#EXPORT_SUPPORT_SAME_ACCOUNT_ONLY>
pub const ContactsContract_Directory_EXPORT_SUPPORT_SAME_ACCOUNT_ONLY : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Directory#LOCAL_INVISIBLE>
pub const ContactsContract_Directory_LOCAL_INVISIBLE : Int64 = 1L

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Directory#PACKAGE_NAME>
pub const ContactsContract_Directory_PACKAGE_NAME : String = "packageName"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Directory#PHOTO_SUPPORT>
pub const ContactsContract_Directory_PHOTO_SUPPORT : String = "photoSupport"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Directory#PHOTO_SUPPORT_FULL>
pub const ContactsContract_Directory_PHOTO_SUPPORT_FULL : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Directory#PHOTO_SUPPORT_FULL_SIZE_ONLY>
pub const ContactsContract_Directory_PHOTO_SUPPORT_FULL_SIZE_ONLY : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Directory#PHOTO_SUPPORT_NONE>
pub const ContactsContract_Directory_PHOTO_SUPPORT_NONE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Directory#PHOTO_SUPPORT_THUMBNAIL_ONLY>
pub const ContactsContract_Directory_PHOTO_SUPPORT_THUMBNAIL_ONLY : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Directory#SHORTCUT_SUPPORT>
pub const ContactsContract_Directory_SHORTCUT_SUPPORT : String = "shortcutSupport"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Directory#SHORTCUT_SUPPORT_DATA_ITEMS_ONLY>
pub const ContactsContract_Directory_SHORTCUT_SUPPORT_DATA_ITEMS_ONLY : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Directory#SHORTCUT_SUPPORT_FULL>
pub const ContactsContract_Directory_SHORTCUT_SUPPORT_FULL : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Directory#SHORTCUT_SUPPORT_NONE>
pub const ContactsContract_Directory_SHORTCUT_SUPPORT_NONE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Directory#TYPE_RESOURCE_ID>
pub const ContactsContract_Directory_TYPE_RESOURCE_ID : String = "typeResourceId"

///|
let m_contacts_contract_directory__is_enterprise_directory_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/ContactsContract$Directory", b"isEnterpriseDirectoryId", b"(J)Z",
  true,
)

///|
/// Return TRUE if a directory ID is from the contacts provider on the enterprise profile.
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Directory#isEnterpriseDirectoryId(long)>
pub fn ContactsContract_Directory::is_enterprise_directory_id(
  directory_id : Int64,
) -> Bool {
  let args = m_contacts_contract_directory__is_enterprise_directory_id.borrow_args(
    1,
  )
  args.set_i64(0, directory_id)
  let value = m_contacts_contract_directory__is_enterprise_directory_id.invoke_static_bool(
    args,
  )
  m_contacts_contract_directory__is_enterprise_directory_id.release_args()
  value
}

///|
let m_contacts_contract_directory__is_remote_directory_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/ContactsContract$Directory", b"isRemoteDirectoryId", b"(J)Z",
  true,
)

///|
/// Return TRUE if it is a remote stored directory.
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Directory#isRemoteDirectoryId(long)>
pub fn ContactsContract_Directory::is_remote_directory_id(
  directory_id : Int64,
) -> Bool {
  let args = m_contacts_contract_directory__is_remote_directory_id.borrow_args(
    1,
  )
  args.set_i64(0, directory_id)
  let value = m_contacts_contract_directory__is_remote_directory_id.invoke_static_bool(
    args,
  )
  m_contacts_contract_directory__is_remote_directory_id.release_args()
  value
}

///|
let m_contacts_contract_directory__notify_directory_change : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/ContactsContract$Directory", b"notifyDirectoryChange", b"(Landroid/content/ContentResolver;)V",
  true,
)

///|
/// Notifies the system of a change in the list of directories handled by a particular directory provider.
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Directory#notifyDirectoryChange(android.content.ContentResolver)>
pub fn[T : @AndroidContent.IsContentResolver] ContactsContract_Directory::notify_directory_change(
  resolver : T,
) -> Unit {
  m_contacts_contract_directory__notify_directory_change.invoke_static_void_obj(
    resolver.as_content_resolver().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ContactsContract_Directory::cast(
  obj : T,
) -> ContactsContract_Directory? {
  @JniRuntime.cast(obj.as_jobject())
}
