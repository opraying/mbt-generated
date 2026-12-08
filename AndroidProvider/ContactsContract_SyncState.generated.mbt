///|
/// A table provided for sync adapters to use for storing private sync state data for contacts.
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.SyncState>
/// java: android.provider.ContactsContract$SyncState
pub struct ContactsContract_SyncState(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContactsContract_SyncState with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_SyncState with fn from_jobject(
  obj,
) {
  ContactsContract_SyncState(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_SyncState with fn static_class_name() {
  Some(b"android/provider/ContactsContract$SyncState")
}

///|
pub impl Eq for ContactsContract_SyncState with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ContactsContract_SyncState with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContactsContract_SyncState with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContactsContract_SyncState with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContactsContract_SyncState with Eq::{equal, not_equal}

///|
pub extend ContactsContract_SyncState with Hash::{hash_combine, hash}

///|
pub extend ContactsContract_SyncState with Show::{output, to_string}

///|
pub impl @debug.Debug for ContactsContract_SyncState with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ContactsContract_SyncState",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContactsContract_SyncState with @debug.Debug::{to_repr}

///|
pub(open) trait IsContactsContract_SyncState {
  fn as_contacts_contract_sync_state(Self) -> ContactsContract_SyncState
}

///|
pub impl IsContactsContract_SyncState for ContactsContract_SyncState with fn as_contacts_contract_sync_state(
  self,
) {
  self
}

///|
pub extend ContactsContract_SyncState with IsContactsContract_SyncState::{
  as_contacts_contract_sync_state,
}

///|
pub impl IsBaseColumns for ContactsContract_SyncState with fn as_base_columns(
  self,
) {
  BaseColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_SyncState with IsBaseColumns::{as_base_columns}

///|
pub impl IsSyncStateContract_Columns for ContactsContract_SyncState with fn as_sync_state_contract_columns(
  self,
) {
  SyncStateContract_Columns::from_jobject(self.0)
}

///|
pub extend ContactsContract_SyncState with IsSyncStateContract_Columns::{
  as_sync_state_contract_columns,
}

///|
pub impl @JavaLang.IsObject for ContactsContract_SyncState with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContactsContract_SyncState with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.SyncState#CONTENT_DIRECTORY>
pub const ContactsContract_SyncState_CONTENT_DIRECTORY : String = "syncstate"

///|
let f_contacts_contract_sync_state__content_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/ContactsContract$SyncState", b"CONTENT_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.SyncState#CONTENT_URI>
pub fn ContactsContract_SyncState::get_content_uri() -> @AndroidNet.Uri? {
  match f_contacts_contract_sync_state__content_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_contacts_contract_sync_state__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/ContactsContract$SyncState", b"get", b"(Landroid/content/ContentProviderClient;Landroid/accounts/Account;)[B",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.SyncState#get(android.content.ContentProviderClient,%20android.accounts.Account)>
pub fn[
  T0 : @AndroidContent.IsContentProviderClient,
  T1 : @AndroidAccounts.IsAccount,
] ContactsContract_SyncState::get(
  provider : T0,
  account : T1,
) -> @JniRuntime.JByteArray? raise @JniRuntime.JniError {
  let args = m_contacts_contract_sync_state__get.borrow_args(2)
  let held0 = provider.as_content_provider_client().as_jobject()
  args.set_obj(0, held0)
  let held1 = account.as_account().as_jobject()
  args.set_obj(1, held1)
  let value = m_contacts_contract_sync_state__get.invoke_static_obj(args)
  m_contacts_contract_sync_state__get.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_contacts_contract_sync_state__get_with_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/ContactsContract$SyncState", b"getWithUri", b"(Landroid/content/ContentProviderClient;Landroid/accounts/Account;)Landroid/util/Pair;",
  true,
)

///|
/// signature: (Landroid/content/ContentProviderClient;Landroid/accounts/Account;)Landroid/util/Pair<Landroid/net/Uri;[B>;
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.SyncState#getWithUri(android.content.ContentProviderClient,%20android.accounts.Account)>
pub fn[
  T0 : @AndroidContent.IsContentProviderClient,
  T1 : @AndroidAccounts.IsAccount,
] ContactsContract_SyncState::get_with_uri(
  provider : T0,
  account : T1,
) -> @AndroidUtil.Pair[@AndroidNet.Uri, @JniRuntime.JObject]? raise @JniRuntime.JniError {
  let args = m_contacts_contract_sync_state__get_with_uri.borrow_args(2)
  let held0 = provider.as_content_provider_client().as_jobject()
  args.set_obj(0, held0)
  let held1 = account.as_account().as_jobject()
  args.set_obj(1, held1)
  let value = m_contacts_contract_sync_state__get_with_uri.invoke_static_obj(
    args,
  )
  m_contacts_contract_sync_state__get_with_uri.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@AndroidUtil.Pair::from_jobject(obj))
  }
}

///|
let m_contacts_contract_sync_state__new_set_operation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/ContactsContract$SyncState", b"newSetOperation", b"(Landroid/accounts/Account;[B)Landroid/content/ContentProviderOperation;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.SyncState#newSetOperation(android.accounts.Account,%20byte[])>
pub fn[T : @AndroidAccounts.IsAccount] ContactsContract_SyncState::new_set_operation(
  account : T,
  data : @JniRuntime.JByteArray,
) -> @AndroidContent.ContentProviderOperation? {
  let args = m_contacts_contract_sync_state__new_set_operation.borrow_args(2)
  let held0 = account.as_account().as_jobject()
  args.set_obj(0, held0)
  let held1 = data.as_jobject()
  args.set_obj(1, held1)
  let value = m_contacts_contract_sync_state__new_set_operation.invoke_static_obj(
    args,
  )
  m_contacts_contract_sync_state__new_set_operation.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidContent.ContentProviderOperation::from_jobject(obj))
  }
}

///|
let m_contacts_contract_sync_state__set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/ContactsContract$SyncState", b"set", b"(Landroid/content/ContentProviderClient;Landroid/accounts/Account;[B)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.SyncState#set(android.content.ContentProviderClient,%20android.accounts.Account,%20byte[])>
pub fn[
  T0 : @AndroidContent.IsContentProviderClient,
  T1 : @AndroidAccounts.IsAccount,
] ContactsContract_SyncState::set(
  provider : T0,
  account : T1,
  data : @JniRuntime.JByteArray,
) -> Unit raise @JniRuntime.JniError {
  let args = m_contacts_contract_sync_state__set.borrow_args(3)
  let held0 = provider.as_content_provider_client().as_jobject()
  args.set_obj(0, held0)
  let held1 = account.as_account().as_jobject()
  args.set_obj(1, held1)
  let held2 = data.as_jobject()
  args.set_obj(2, held2)
  m_contacts_contract_sync_state__set.invoke_static_void(args)
  m_contacts_contract_sync_state__set.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
}

///|
pub fn[T : @JniRuntime.JavaObject] ContactsContract_SyncState::cast(
  obj : T,
) -> ContactsContract_SyncState? {
  @JniRuntime.cast(obj.as_jobject())
}
