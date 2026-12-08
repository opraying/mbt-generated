///|
/// The settings over all of the people
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.Settings>
/// java: android.provider.Contacts$Settings
pub struct Contacts_Settings(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Contacts_Settings with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Contacts_Settings with fn from_jobject(obj) {
  Contacts_Settings(obj)
}

///|
pub impl @JniRuntime.JavaObject for Contacts_Settings with fn static_class_name() {
  Some(b"android/provider/Contacts$Settings")
}

///|
pub impl Eq for Contacts_Settings with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Contacts_Settings with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Contacts_Settings with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Contacts_Settings with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Contacts_Settings with Eq::{equal, not_equal}

///|
pub extend Contacts_Settings with Hash::{hash_combine, hash}

///|
pub extend Contacts_Settings with Show::{output, to_string}

///|
pub impl @debug.Debug for Contacts_Settings with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Contacts_Settings",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Contacts_Settings with @debug.Debug::{to_repr}

///|
pub(open) trait IsContacts_Settings {
  fn as_contacts_settings(Self) -> Contacts_Settings
}

///|
pub impl IsContacts_Settings for Contacts_Settings with fn as_contacts_settings(
  self,
) {
  self
}

///|
pub extend Contacts_Settings with IsContacts_Settings::{as_contacts_settings}

///|
pub impl IsBaseColumns for Contacts_Settings with fn as_base_columns(self) {
  BaseColumns::from_jobject(self.0)
}

///|
pub extend Contacts_Settings with IsBaseColumns::{as_base_columns}

///|
pub impl IsContacts_SettingsColumns for Contacts_Settings with fn as_contacts_settings_columns(
  self,
) {
  Contacts_SettingsColumns::from_jobject(self.0)
}

///|
pub extend Contacts_Settings with IsContacts_SettingsColumns::{
  as_contacts_settings_columns,
}

///|
pub impl @JavaLang.IsObject for Contacts_Settings with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Contacts_Settings with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.Settings#CONTENT_DIRECTORY>
pub const Contacts_Settings_CONTENT_DIRECTORY : String = "settings"

///|
let f_contacts_settings__content_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/Contacts$Settings", b"CONTENT_URI", b"Landroid/net/Uri;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.Settings#CONTENT_URI>
pub fn Contacts_Settings::get_content_uri() -> @AndroidNet.Uri? {
  match f_contacts_settings__content_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.Settings#DEFAULT_SORT_ORDER>
pub const Contacts_Settings_DEFAULT_SORT_ORDER : String = "key ASC"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.Settings#SYNC_EVERYTHING>
pub const Contacts_Settings_SYNC_EVERYTHING : String = "syncEverything"

///|
let m_contacts_settings__get_setting : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/Contacts$Settings", b"getSetting", b"(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.Settings#getSetting(android.content.ContentResolver,%20java.lang.String,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContentResolver] Contacts_Settings::get_setting(
  cr : T,
  account : String,
  key : String,
) -> String? {
  let args = m_contacts_settings__get_setting.borrow_args(3)
  let held0 = cr.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, account)
  args.set_string(2, key)
  let value = m_contacts_settings__get_setting.invoke_static_string(args)
  args.drop_locals()
  m_contacts_settings__get_setting.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_contacts_settings__set_setting : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/Contacts$Settings", b"setSetting", b"(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.Settings#setSetting(android.content.ContentResolver,%20java.lang.String,%20java.lang.String,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContentResolver] Contacts_Settings::set_setting(
  cr : T,
  account : String,
  key : String,
  value : String,
) -> Unit {
  let args = m_contacts_settings__set_setting.borrow_args(4)
  let held0 = cr.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, account)
  args.set_string(2, key)
  args.set_string(3, value)
  m_contacts_settings__set_setting.invoke_static_void(args)
  args.drop_locals()
  m_contacts_settings__set_setting.release_args()
  @JniRuntime.keepalive(held0)
}

///|
pub fn[T : @JniRuntime.JavaObject] Contacts_Settings::cast(
  obj : T,
) -> Contacts_Settings? {
  @JniRuntime.cast(obj.as_jobject())
}
