///|
/// Contacts-specific settings for various `Account`'s.
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Settings>
/// java: android.provider.ContactsContract$Settings
pub struct ContactsContract_Settings(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContactsContract_Settings with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_Settings with fn from_jobject(
  obj,
) {
  ContactsContract_Settings(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_Settings with fn static_class_name() {
  Some(b"android/provider/ContactsContract$Settings")
}

///|
pub impl Eq for ContactsContract_Settings with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ContactsContract_Settings with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContactsContract_Settings with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContactsContract_Settings with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContactsContract_Settings with Eq::{equal, not_equal}

///|
pub extend ContactsContract_Settings with Hash::{hash_combine, hash}

///|
pub extend ContactsContract_Settings with Show::{output, to_string}

///|
pub impl @debug.Debug for ContactsContract_Settings with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ContactsContract_Settings",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContactsContract_Settings with @debug.Debug::{to_repr}

///|
pub(open) trait IsContactsContract_Settings {
  fn as_contacts_contract_settings(Self) -> ContactsContract_Settings
}

///|
pub impl IsContactsContract_Settings for ContactsContract_Settings with fn as_contacts_contract_settings(
  self,
) {
  self
}

///|
pub extend ContactsContract_Settings with IsContactsContract_Settings::{
  as_contacts_contract_settings,
}

///|
pub impl IsContactsContract_SettingsColumns for ContactsContract_Settings with fn as_contacts_contract_settings_columns(
  self,
) {
  ContactsContract_SettingsColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_Settings with IsContactsContract_SettingsColumns::{
  as_contacts_contract_settings_columns,
}

///|
pub impl @JavaLang.IsObject for ContactsContract_Settings with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContactsContract_Settings with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Settings#ACTION_SET_DEFAULT_ACCOUNT>
pub const ContactsContract_Settings_ACTION_SET_DEFAULT_ACCOUNT : String = "android.provider.action.SET_DEFAULT_ACCOUNT"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Settings#CONTENT_ITEM_TYPE>
pub const ContactsContract_Settings_CONTENT_ITEM_TYPE : String = "vnd.android.cursor.item/setting"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Settings#CONTENT_TYPE>
pub const ContactsContract_Settings_CONTENT_TYPE : String = "vnd.android.cursor.dir/setting"

///|
let f_contacts_contract_settings__content_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/ContactsContract$Settings", b"CONTENT_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Settings#CONTENT_URI>
pub fn ContactsContract_Settings::get_content_uri() -> @AndroidNet.Uri? {
  match f_contacts_contract_settings__content_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_contacts_contract_settings__get_default_account : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/ContactsContract$Settings", b"getDefaultAccount", b"(Landroid/content/ContentResolver;)Landroid/accounts/Account;",
  true,
)

///|
/// Get the account that is set as the default account for new contacts, which should be initially selected when creating a new contact on contact management apps.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Settings#getDefaultAccount(android.content.ContentResolver)>
pub fn[T : @AndroidContent.IsContentResolver] ContactsContract_Settings::get_default_account(
  resolver : T,
) -> @AndroidAccounts.Account? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_contacts_contract_settings__get_default_account.invoke_static_obj_obj(
    resolver.as_content_resolver().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidAccounts.Account::from_jobject(obj))
  }
}

///|
pub fn ContactsContract_Settings::get_default_account_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] ContactsContract_Settings::cast(
  obj : T,
) -> ContactsContract_Settings? {
  @JniRuntime.cast(obj.as_jobject())
}
