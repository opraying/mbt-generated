///|
/// Class containing utility methods around determine what accounts in the ContactsProvider are related to the SIM cards in the device.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.SimContacts>
/// java: android.provider.ContactsContract$SimContacts
pub struct ContactsContract_SimContacts(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContactsContract_SimContacts with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_SimContacts with fn from_jobject(
  obj,
) {
  ContactsContract_SimContacts(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_SimContacts with fn static_class_name() {
  Some(b"android/provider/ContactsContract$SimContacts")
}

///|
pub impl Eq for ContactsContract_SimContacts with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ContactsContract_SimContacts with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContactsContract_SimContacts with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContactsContract_SimContacts with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContactsContract_SimContacts with Eq::{equal, not_equal}

///|
pub extend ContactsContract_SimContacts with Hash::{hash_combine, hash}

///|
pub extend ContactsContract_SimContacts with Show::{output, to_string}

///|
pub impl @debug.Debug for ContactsContract_SimContacts with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ContactsContract_SimContacts",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContactsContract_SimContacts with @debug.Debug::{to_repr}

///|
pub(open) trait IsContactsContract_SimContacts {
  fn as_contacts_contract_sim_contacts(Self) -> ContactsContract_SimContacts
}

///|
pub impl IsContactsContract_SimContacts for ContactsContract_SimContacts with fn as_contacts_contract_sim_contacts(
  self,
) {
  self
}

///|
pub extend ContactsContract_SimContacts with IsContactsContract_SimContacts::{
  as_contacts_contract_sim_contacts,
}

///|
pub impl @JavaLang.IsObject for ContactsContract_SimContacts with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContactsContract_SimContacts with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.SimContacts#ACTION_SIM_ACCOUNTS_CHANGED>
pub const ContactsContract_SimContacts_ACTION_SIM_ACCOUNTS_CHANGED : String = "android.provider.action.SIM_ACCOUNTS_CHANGED"

///|
let m_contacts_contract_sim_contacts__get_sim_accounts : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/ContactsContract$SimContacts", b"getSimAccounts", b"(Landroid/content/ContentResolver;)Ljava/util/List;",
  true,
)

///|
/// Returns all known SIM accounts.
/// signature: (Landroid/content/ContentResolver;)Ljava/util/List<Landroid/provider/ContactsContract$SimAccount;>;
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.SimContacts#getSimAccounts(android.content.ContentResolver)>
pub fn[T : @AndroidContent.IsContentResolver] ContactsContract_SimContacts::get_sim_accounts(
  content_resolver : T,
) -> @JavaUtil.List[ContactsContract_SimAccount] raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_contacts_contract_sim_contacts__get_sim_accounts.invoke_static_obj_obj(
    content_resolver.as_content_resolver().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn ContactsContract_SimContacts::get_sim_accounts_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
pub fn[T : @JniRuntime.JavaObject] ContactsContract_SimContacts::cast(
  obj : T,
) -> ContactsContract_SimContacts? {
  @JniRuntime.cast(obj.as_jobject())
}
