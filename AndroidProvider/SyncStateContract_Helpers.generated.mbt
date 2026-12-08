///|
/// Docs: <https://developer.android.com/reference/android/provider/SyncStateContract.Helpers>
/// java: android.provider.SyncStateContract$Helpers
pub struct SyncStateContract_Helpers(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SyncStateContract_Helpers with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SyncStateContract_Helpers with fn from_jobject(
  obj,
) {
  SyncStateContract_Helpers(obj)
}

///|
pub impl @JniRuntime.JavaObject for SyncStateContract_Helpers with fn static_class_name() {
  Some(b"android/provider/SyncStateContract$Helpers")
}

///|
pub impl Eq for SyncStateContract_Helpers with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SyncStateContract_Helpers with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SyncStateContract_Helpers with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SyncStateContract_Helpers with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SyncStateContract_Helpers with Eq::{equal, not_equal}

///|
pub extend SyncStateContract_Helpers with Hash::{hash_combine, hash}

///|
pub extend SyncStateContract_Helpers with Show::{output, to_string}

///|
pub impl @debug.Debug for SyncStateContract_Helpers with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SyncStateContract_Helpers",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SyncStateContract_Helpers with @debug.Debug::{to_repr}

///|
pub(open) trait IsSyncStateContract_Helpers {
  fn as_sync_state_contract_helpers(Self) -> SyncStateContract_Helpers
}

///|
pub impl IsSyncStateContract_Helpers for SyncStateContract_Helpers with fn as_sync_state_contract_helpers(
  self,
) {
  self
}

///|
pub extend SyncStateContract_Helpers with IsSyncStateContract_Helpers::{
  as_sync_state_contract_helpers,
}

///|
pub impl @JavaLang.IsObject for SyncStateContract_Helpers with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SyncStateContract_Helpers with @JavaLang.IsObject::{as_object}

///|
let m_sync_state_contract_helpers__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/SyncStateContract$Helpers", b"get", b"(Landroid/content/ContentProviderClient;Landroid/net/Uri;Landroid/accounts/Account;)[B",
  true,
)

///|
/// Get the sync state that is associated with the account or null.
/// Docs: <https://developer.android.com/reference/android/provider/SyncStateContract.Helpers#get(android.content.ContentProviderClient,%20android.net.Uri,%20android.accounts.Account)>
pub fn[
  T0 : @AndroidContent.IsContentProviderClient,
  T1 : @AndroidNet.IsUri,
  T2 : @AndroidAccounts.IsAccount,
] SyncStateContract_Helpers::get(
  provider : T0,
  uri : T1,
  account : T2,
) -> @JniRuntime.JByteArray? raise @JniRuntime.JniError {
  let args = m_sync_state_contract_helpers__get.borrow_args(3)
  let held0 = provider.as_content_provider_client().as_jobject()
  args.set_obj(0, held0)
  let held1 = uri.as_uri().as_jobject()
  args.set_obj(1, held1)
  let held2 = account.as_account().as_jobject()
  args.set_obj(2, held2)
  let value = m_sync_state_contract_helpers__get.invoke_static_obj(args)
  m_sync_state_contract_helpers__get.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_sync_state_contract_helpers__get_with_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/SyncStateContract$Helpers", b"getWithUri", b"(Landroid/content/ContentProviderClient;Landroid/net/Uri;Landroid/accounts/Account;)Landroid/util/Pair;",
  true,
)

///|
/// signature: (Landroid/content/ContentProviderClient;Landroid/net/Uri;Landroid/accounts/Account;)Landroid/util/Pair<Landroid/net/Uri;[B>;
/// Docs: <https://developer.android.com/reference/android/provider/SyncStateContract.Helpers#getWithUri(android.content.ContentProviderClient,%20android.net.Uri,%20android.accounts.Account)>
pub fn[
  T0 : @AndroidContent.IsContentProviderClient,
  T1 : @AndroidNet.IsUri,
  T2 : @AndroidAccounts.IsAccount,
] SyncStateContract_Helpers::get_with_uri(
  provider : T0,
  uri : T1,
  account : T2,
) -> @AndroidUtil.Pair[@AndroidNet.Uri, @JniRuntime.JObject]? raise @JniRuntime.JniError {
  let args = m_sync_state_contract_helpers__get_with_uri.borrow_args(3)
  let held0 = provider.as_content_provider_client().as_jobject()
  args.set_obj(0, held0)
  let held1 = uri.as_uri().as_jobject()
  args.set_obj(1, held1)
  let held2 = account.as_account().as_jobject()
  args.set_obj(2, held2)
  let value = m_sync_state_contract_helpers__get_with_uri.invoke_static_obj(
    args,
  )
  m_sync_state_contract_helpers__get_with_uri.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@AndroidUtil.Pair::from_jobject(obj))
  }
}

///|
let m_sync_state_contract_helpers__insert : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/SyncStateContract$Helpers", b"insert", b"(Landroid/content/ContentProviderClient;Landroid/net/Uri;Landroid/accounts/Account;[B)Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/SyncStateContract.Helpers#insert(android.content.ContentProviderClient,%20android.net.Uri,%20android.accounts.Account,%20byte[])>
pub fn[
  T0 : @AndroidContent.IsContentProviderClient,
  T1 : @AndroidNet.IsUri,
  T2 : @AndroidAccounts.IsAccount,
] SyncStateContract_Helpers::insert(
  provider : T0,
  uri : T1,
  account : T2,
  data : @JniRuntime.JByteArray,
) -> @AndroidNet.Uri? raise @JniRuntime.JniError {
  let args = m_sync_state_contract_helpers__insert.borrow_args(4)
  let held0 = provider.as_content_provider_client().as_jobject()
  args.set_obj(0, held0)
  let held1 = uri.as_uri().as_jobject()
  args.set_obj(1, held1)
  let held2 = account.as_account().as_jobject()
  args.set_obj(2, held2)
  let held3 = data.as_jobject()
  args.set_obj(3, held3)
  let value = m_sync_state_contract_helpers__insert.invoke_static_obj(args)
  m_sync_state_contract_helpers__insert.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_sync_state_contract_helpers__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/SyncStateContract$Helpers", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/SyncStateContract.Helpers#Helpers()>
pub fn SyncStateContract_Helpers::new() -> SyncStateContract_Helpers {
  let made = m_sync_state_contract_helpers__new.invoke_new_0()
  match made {
    Some(obj) => SyncStateContract_Helpers::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SyncStateContract_Helpers::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_sync_state_contract_helpers__new_set_operation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/SyncStateContract$Helpers", b"newSetOperation", b"(Landroid/net/Uri;Landroid/accounts/Account;[B)Landroid/content/ContentProviderOperation;",
  true,
)

///|
/// Creates and returns a ContentProviderOperation that assigns the data array as the sync state for the given account.
/// Docs: <https://developer.android.com/reference/android/provider/SyncStateContract.Helpers#newSetOperation(android.net.Uri,%20android.accounts.Account,%20byte[])>
pub fn[T0 : @AndroidNet.IsUri, T1 : @AndroidAccounts.IsAccount] SyncStateContract_Helpers::new_set_operation(
  uri : T0,
  account : T1,
  data : @JniRuntime.JByteArray,
) -> @AndroidContent.ContentProviderOperation? {
  let args = m_sync_state_contract_helpers__new_set_operation.borrow_args(3)
  let held0 = uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  let held1 = account.as_account().as_jobject()
  args.set_obj(1, held1)
  let held2 = data.as_jobject()
  args.set_obj(2, held2)
  let value = m_sync_state_contract_helpers__new_set_operation.invoke_static_obj(
    args,
  )
  m_sync_state_contract_helpers__new_set_operation.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidContent.ContentProviderOperation::from_jobject(obj))
  }
}

///|
let m_sync_state_contract_helpers__new_update_operation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/SyncStateContract$Helpers", b"newUpdateOperation", b"(Landroid/net/Uri;[B)Landroid/content/ContentProviderOperation;",
  true,
)

///|
/// Creates and returns a ContentProviderOperation that assigns the data array as the sync state for the given account.
/// Docs: <https://developer.android.com/reference/android/provider/SyncStateContract.Helpers#newUpdateOperation(android.net.Uri,%20byte[])>
pub fn[T : @AndroidNet.IsUri] SyncStateContract_Helpers::new_update_operation(
  uri : T,
  data : @JniRuntime.JByteArray,
) -> @AndroidContent.ContentProviderOperation? {
  let args = m_sync_state_contract_helpers__new_update_operation.borrow_args(2)
  let held0 = uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  let held1 = data.as_jobject()
  args.set_obj(1, held1)
  let value = m_sync_state_contract_helpers__new_update_operation.invoke_static_obj(
    args,
  )
  m_sync_state_contract_helpers__new_update_operation.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidContent.ContentProviderOperation::from_jobject(obj))
  }
}

///|
let m_sync_state_contract_helpers__set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/SyncStateContract$Helpers", b"set", b"(Landroid/content/ContentProviderClient;Landroid/net/Uri;Landroid/accounts/Account;[B)V",
  true,
)

///|
/// Assigns the data array as the sync state for the given account.
/// Docs: <https://developer.android.com/reference/android/provider/SyncStateContract.Helpers#set(android.content.ContentProviderClient,%20android.net.Uri,%20android.accounts.Account,%20byte[])>
pub fn[
  T0 : @AndroidContent.IsContentProviderClient,
  T1 : @AndroidNet.IsUri,
  T2 : @AndroidAccounts.IsAccount,
] SyncStateContract_Helpers::set(
  provider : T0,
  uri : T1,
  account : T2,
  data : @JniRuntime.JByteArray,
) -> Unit raise @JniRuntime.JniError {
  let args = m_sync_state_contract_helpers__set.borrow_args(4)
  let held0 = provider.as_content_provider_client().as_jobject()
  args.set_obj(0, held0)
  let held1 = uri.as_uri().as_jobject()
  args.set_obj(1, held1)
  let held2 = account.as_account().as_jobject()
  args.set_obj(2, held2)
  let held3 = data.as_jobject()
  args.set_obj(3, held3)
  m_sync_state_contract_helpers__set.invoke_static_void(args)
  m_sync_state_contract_helpers__set.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.check_jni()
}

///|
let m_sync_state_contract_helpers__update : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/SyncStateContract$Helpers", b"update", b"(Landroid/content/ContentProviderClient;Landroid/net/Uri;[B)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/SyncStateContract.Helpers#update(android.content.ContentProviderClient,%20android.net.Uri,%20byte[])>
pub fn[T0 : @AndroidContent.IsContentProviderClient, T1 : @AndroidNet.IsUri] SyncStateContract_Helpers::update(
  provider : T0,
  uri : T1,
  data : @JniRuntime.JByteArray,
) -> Unit raise @JniRuntime.JniError {
  let args = m_sync_state_contract_helpers__update.borrow_args(3)
  let held0 = provider.as_content_provider_client().as_jobject()
  args.set_obj(0, held0)
  let held1 = uri.as_uri().as_jobject()
  args.set_obj(1, held1)
  let held2 = data.as_jobject()
  args.set_obj(2, held2)
  m_sync_state_contract_helpers__update.invoke_static_void(args)
  m_sync_state_contract_helpers__update.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
}

///|
pub fn[T : @JniRuntime.JavaObject] SyncStateContract_Helpers::cast(
  obj : T,
) -> SyncStateContract_Helpers? {
  @JniRuntime.cast(obj.as_jobject())
}
