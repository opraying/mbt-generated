///|
/// An abstract implementation of a SyncAdapter that spawns a thread to invoke a sync operation.
/// Docs: <https://developer.android.com/reference/android/content/AbstractThreadedSyncAdapter>
/// java: android.content.AbstractThreadedSyncAdapter
pub struct AbstractThreadedSyncAdapter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AbstractThreadedSyncAdapter with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AbstractThreadedSyncAdapter with fn from_jobject(
  obj,
) {
  AbstractThreadedSyncAdapter(obj)
}

///|
pub impl @JniRuntime.JavaObject for AbstractThreadedSyncAdapter with fn static_class_name() {
  Some(b"android/content/AbstractThreadedSyncAdapter")
}

///|
pub impl Eq for AbstractThreadedSyncAdapter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AbstractThreadedSyncAdapter with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AbstractThreadedSyncAdapter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AbstractThreadedSyncAdapter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AbstractThreadedSyncAdapter with Eq::{equal, not_equal}

///|
pub extend AbstractThreadedSyncAdapter with Hash::{hash_combine, hash}

///|
pub extend AbstractThreadedSyncAdapter with Show::{output, to_string}

///|
pub impl @debug.Debug for AbstractThreadedSyncAdapter with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AbstractThreadedSyncAdapter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AbstractThreadedSyncAdapter with @debug.Debug::{to_repr}

///|
pub(open) trait IsAbstractThreadedSyncAdapter {
  fn as_abstract_threaded_sync_adapter(Self) -> AbstractThreadedSyncAdapter
}

///|
pub impl IsAbstractThreadedSyncAdapter for AbstractThreadedSyncAdapter with fn as_abstract_threaded_sync_adapter(
  self,
) {
  self
}

///|
pub extend AbstractThreadedSyncAdapter with IsAbstractThreadedSyncAdapter::{
  as_abstract_threaded_sync_adapter,
}

///|
pub impl @JavaLang.IsObject for AbstractThreadedSyncAdapter with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AbstractThreadedSyncAdapter with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/content/AbstractThreadedSyncAdapter#LOG_SYNC_DETAILS>
pub const AbstractThreadedSyncAdapter_LOG_SYNC_DETAILS : Int32 = 2743

///|
let m_abstract_threaded_sync_adapter__context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/AbstractThreadedSyncAdapter", b"getContext", b"()Landroid/content/Context;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/AbstractThreadedSyncAdapter#getContext()>
pub fn AbstractThreadedSyncAdapter::context(
  self : AbstractThreadedSyncAdapter,
) -> Context? {
  let value = m_abstract_threaded_sync_adapter__context.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Context::from_jobject(obj))
  }
}

///|
let m_abstract_threaded_sync_adapter__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/AbstractThreadedSyncAdapter", b"<init>", b"(Landroid/content/Context;Z)V",
  false,
)

///|
/// Creates an `AbstractThreadedSyncAdapter`.
/// Docs: <https://developer.android.com/reference/android/content/AbstractThreadedSyncAdapter#AbstractThreadedSyncAdapter(android.content.Context,%20boolean)>
pub fn[T : IsContext] AbstractThreadedSyncAdapter::new(
  context : T,
  auto_initialize : Bool,
) -> AbstractThreadedSyncAdapter {
  let args = m_abstract_threaded_sync_adapter__new.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, auto_initialize)
  let made = m_abstract_threaded_sync_adapter__new.invoke_new(args)
  m_abstract_threaded_sync_adapter__new.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => AbstractThreadedSyncAdapter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AbstractThreadedSyncAdapter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_abstract_threaded_sync_adapter__new_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/AbstractThreadedSyncAdapter", b"<init>", b"(Landroid/content/Context;ZZ)V",
  false,
)

///|
/// Creates an `AbstractThreadedSyncAdapter`.
/// Docs: <https://developer.android.com/reference/android/content/AbstractThreadedSyncAdapter#AbstractThreadedSyncAdapter(android.content.Context,%20boolean,%20boolean)>
pub fn[T : IsContext] AbstractThreadedSyncAdapter::new_bool(
  context : T,
  auto_initialize : Bool,
  allow_parallel_syncs : Bool,
) -> AbstractThreadedSyncAdapter {
  let args = m_abstract_threaded_sync_adapter__new_bool.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, auto_initialize)
  args.set_bool(2, allow_parallel_syncs)
  let made = m_abstract_threaded_sync_adapter__new_bool.invoke_new(args)
  m_abstract_threaded_sync_adapter__new_bool.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => AbstractThreadedSyncAdapter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AbstractThreadedSyncAdapter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_abstract_threaded_sync_adapter__on_perform_sync : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/AbstractThreadedSyncAdapter", b"onPerformSync", b"(Landroid/accounts/Account;Landroid/os/Bundle;Ljava/lang/String;Landroid/content/ContentProviderClient;Landroid/content/SyncResult;)V",
  false,
)

///|
/// Perform a sync for this account.
/// Docs: <https://developer.android.com/reference/android/content/AbstractThreadedSyncAdapter#onPerformSync(android.accounts.Account,%20android.os.Bundle,%20java.lang.String,%20android.content.ContentProviderClient,%20android.content.SyncResult)>
pub fn[
  T0 : @AndroidAccounts.IsAccount,
  T1 : @AndroidOs.IsBundle,
  T3 : IsContentProviderClient,
  T4 : IsSyncResult,
] AbstractThreadedSyncAdapter::on_perform_sync(
  self : AbstractThreadedSyncAdapter,
  account : T0,
  extras : T1,
  authority : String,
  provider : T3,
  sync_result : T4,
) -> Unit {
  let args = m_abstract_threaded_sync_adapter__on_perform_sync.borrow_args(5)
  let held0 = account.as_account().as_jobject()
  args.set_obj(0, held0)
  let held1 = extras.as_bundle().as_jobject()
  args.set_obj(1, held1)
  args.set_string(2, authority)
  let held3 = provider.as_content_provider_client().as_jobject()
  args.set_obj(3, held3)
  let held4 = sync_result.as_sync_result().as_jobject()
  args.set_obj(4, held4)
  m_abstract_threaded_sync_adapter__on_perform_sync.invoke_void(self.0, args)
  args.drop_locals()
  m_abstract_threaded_sync_adapter__on_perform_sync.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
}

///|
let m_abstract_threaded_sync_adapter__on_security_exception : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/AbstractThreadedSyncAdapter", b"onSecurityException", b"(Landroid/accounts/Account;Landroid/os/Bundle;Ljava/lang/String;Landroid/content/SyncResult;)V",
  false,
)

///|
/// Report that there was a security exception when opening the content provider prior to calling `#onPerformSync`.
/// Docs: <https://developer.android.com/reference/android/content/AbstractThreadedSyncAdapter#onSecurityException(android.accounts.Account,%20android.os.Bundle,%20java.lang.String,%20android.content.SyncResult)>
pub fn[
  T0 : @AndroidAccounts.IsAccount,
  T1 : @AndroidOs.IsBundle,
  T3 : IsSyncResult,
] AbstractThreadedSyncAdapter::on_security_exception(
  self : AbstractThreadedSyncAdapter,
  account : T0,
  extras : T1,
  authority : String,
  sync_result : T3,
) -> Unit {
  let args = m_abstract_threaded_sync_adapter__on_security_exception.borrow_args(
    4,
  )
  let held0 = account.as_account().as_jobject()
  args.set_obj(0, held0)
  let held1 = extras.as_bundle().as_jobject()
  args.set_obj(1, held1)
  args.set_string(2, authority)
  let held3 = sync_result.as_sync_result().as_jobject()
  args.set_obj(3, held3)
  m_abstract_threaded_sync_adapter__on_security_exception.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_abstract_threaded_sync_adapter__on_security_exception.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
}

///|
let m_abstract_threaded_sync_adapter__on_sync_canceled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/AbstractThreadedSyncAdapter", b"onSyncCanceled", b"()V", false,
)

///|
/// Indicates that a sync operation has been canceled.
/// Docs: <https://developer.android.com/reference/android/content/AbstractThreadedSyncAdapter#onSyncCanceled()>
pub fn AbstractThreadedSyncAdapter::on_sync_canceled(
  self : AbstractThreadedSyncAdapter,
) -> Unit {
  m_abstract_threaded_sync_adapter__on_sync_canceled.invoke_void_0(self.0)
}

///|
let m_abstract_threaded_sync_adapter__on_sync_canceled_thread : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/AbstractThreadedSyncAdapter", b"onSyncCanceled", b"(Ljava/lang/Thread;)V",
  false,
)

///|
/// Indicates that a sync operation has been canceled.
/// Docs: <https://developer.android.com/reference/android/content/AbstractThreadedSyncAdapter#onSyncCanceled(java.lang.Thread)>
pub fn[T : @JavaLang.IsThread] AbstractThreadedSyncAdapter::on_sync_canceled_thread(
  self : AbstractThreadedSyncAdapter,
  thread : T,
) -> Unit {
  m_abstract_threaded_sync_adapter__on_sync_canceled_thread.invoke_void_obj(
    self.0,
    thread.as_thread().as_jobject(),
  )
}

///|
let m_abstract_threaded_sync_adapter__on_unsyncable_account : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/AbstractThreadedSyncAdapter", b"onUnsyncableAccount", b"()Z",
  false,
)

///|
/// Allows to defer syncing until all accounts are properly set up.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/AbstractThreadedSyncAdapter#onUnsyncableAccount()>
pub fn AbstractThreadedSyncAdapter::on_unsyncable_account(
  self : AbstractThreadedSyncAdapter,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_abstract_threaded_sync_adapter__on_unsyncable_account.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn AbstractThreadedSyncAdapter::on_unsyncable_account_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_abstract_threaded_sync_adapter__sync_adapter_binder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/AbstractThreadedSyncAdapter", b"getSyncAdapterBinder", b"()Landroid/os/IBinder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/AbstractThreadedSyncAdapter#getSyncAdapterBinder()>
pub fn AbstractThreadedSyncAdapter::sync_adapter_binder(
  self : AbstractThreadedSyncAdapter,
) -> @AndroidOs.IBinder? {
  let value = m_abstract_threaded_sync_adapter__sync_adapter_binder.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.IBinder::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] AbstractThreadedSyncAdapter::cast(
  obj : T,
) -> AbstractThreadedSyncAdapter? {
  @JniRuntime.cast(obj.as_jobject())
}
