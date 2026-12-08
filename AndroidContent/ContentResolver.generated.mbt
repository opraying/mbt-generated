///|
/// This class provides applications access to the content model.
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver>
/// java: android.content.ContentResolver
pub struct ContentResolver(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContentResolver with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContentResolver with fn from_jobject(obj) {
  ContentResolver(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContentResolver with fn static_class_name() {
  Some(b"android/content/ContentResolver")
}

///|
pub impl Eq for ContentResolver with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ContentResolver with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContentResolver with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContentResolver with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContentResolver with Eq::{equal, not_equal}

///|
pub extend ContentResolver with Hash::{hash_combine, hash}

///|
pub extend ContentResolver with Show::{output, to_string}

///|
pub impl @debug.Debug for ContentResolver with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ContentResolver",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContentResolver with @debug.Debug::{to_repr}

///|
pub(open) trait IsContentResolver {
  fn as_content_resolver(Self) -> ContentResolver
}

///|
pub impl IsContentResolver for ContentResolver with fn as_content_resolver(self) {
  self
}

///|
pub extend ContentResolver with IsContentResolver::{as_content_resolver}

///|
pub impl @JavaLang.IsObject for ContentResolver with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContentResolver with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#ANY_CURSOR_ITEM_TYPE>
pub const ContentResolver_ANY_CURSOR_ITEM_TYPE : String = "vnd.android.cursor.item/*"

///|
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#CURSOR_DIR_BASE_TYPE>
pub const ContentResolver_CURSOR_DIR_BASE_TYPE : String = "vnd.android.cursor.dir"

///|
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#CURSOR_ITEM_BASE_TYPE>
pub const ContentResolver_CURSOR_ITEM_BASE_TYPE : String = "vnd.android.cursor.item"

///|
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#EXTRA_HONORED_ARGS>
pub const ContentResolver_EXTRA_HONORED_ARGS : String = "android.content.extra.HONORED_ARGS"

///|
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#EXTRA_REFRESH_SUPPORTED>
pub const ContentResolver_EXTRA_REFRESH_SUPPORTED : String = "android.content.extra.REFRESH_SUPPORTED"

///|
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#EXTRA_SIZE>
pub const ContentResolver_EXTRA_SIZE : String = "android.content.extra.SIZE"

///|
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#EXTRA_TOTAL_COUNT>
pub const ContentResolver_EXTRA_TOTAL_COUNT : String = "android.content.extra.TOTAL_COUNT"

///|
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#NOTIFY_DELETE>
pub const ContentResolver_NOTIFY_DELETE : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#NOTIFY_INSERT>
pub const ContentResolver_NOTIFY_INSERT : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#NOTIFY_SKIP_NOTIFY_FOR_DESCENDANTS>
pub const ContentResolver_NOTIFY_SKIP_NOTIFY_FOR_DESCENDANTS : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#NOTIFY_SYNC_TO_NETWORK>
pub const ContentResolver_NOTIFY_SYNC_TO_NETWORK : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#NOTIFY_UPDATE>
pub const ContentResolver_NOTIFY_UPDATE : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#QUERY_ARG_GROUP_COLUMNS>
pub const ContentResolver_QUERY_ARG_GROUP_COLUMNS : String = "android:query-arg-group-columns"

///|
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#QUERY_ARG_LIMIT>
pub const ContentResolver_QUERY_ARG_LIMIT : String = "android:query-arg-limit"

///|
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#QUERY_ARG_OFFSET>
pub const ContentResolver_QUERY_ARG_OFFSET : String = "android:query-arg-offset"

///|
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#QUERY_ARG_SORT_COLLATION>
pub const ContentResolver_QUERY_ARG_SORT_COLLATION : String = "android:query-arg-sort-collation"

///|
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#QUERY_ARG_SORT_COLUMNS>
pub const ContentResolver_QUERY_ARG_SORT_COLUMNS : String = "android:query-arg-sort-columns"

///|
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#QUERY_ARG_SORT_DIRECTION>
pub const ContentResolver_QUERY_ARG_SORT_DIRECTION : String = "android:query-arg-sort-direction"

///|
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#QUERY_ARG_SORT_LOCALE>
pub const ContentResolver_QUERY_ARG_SORT_LOCALE : String = "android:query-arg-sort-locale"

///|
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#QUERY_ARG_SQL_GROUP_BY>
pub const ContentResolver_QUERY_ARG_SQL_GROUP_BY : String = "android:query-arg-sql-group-by"

///|
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#QUERY_ARG_SQL_HAVING>
pub const ContentResolver_QUERY_ARG_SQL_HAVING : String = "android:query-arg-sql-having"

///|
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#QUERY_ARG_SQL_LIMIT>
pub const ContentResolver_QUERY_ARG_SQL_LIMIT : String = "android:query-arg-sql-limit"

///|
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#QUERY_ARG_SQL_SELECTION>
pub const ContentResolver_QUERY_ARG_SQL_SELECTION : String = "android:query-arg-sql-selection"

///|
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#QUERY_ARG_SQL_SELECTION_ARGS>
pub const ContentResolver_QUERY_ARG_SQL_SELECTION_ARGS : String = "android:query-arg-sql-selection-args"

///|
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#QUERY_ARG_SQL_SORT_ORDER>
pub const ContentResolver_QUERY_ARG_SQL_SORT_ORDER : String = "android:query-arg-sql-sort-order"

///|
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#QUERY_SORT_DIRECTION_ASCENDING>
pub const ContentResolver_QUERY_SORT_DIRECTION_ASCENDING : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#QUERY_SORT_DIRECTION_DESCENDING>
pub const ContentResolver_QUERY_SORT_DIRECTION_DESCENDING : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#SCHEME_ANDROID_RESOURCE>
pub const ContentResolver_SCHEME_ANDROID_RESOURCE : String = "android.resource"

///|
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#SCHEME_CONTENT>
pub const ContentResolver_SCHEME_CONTENT : String = "content"

///|
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#SCHEME_FILE>
pub const ContentResolver_SCHEME_FILE : String = "file"

///|
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#SYNC_EXTRAS_ACCOUNT>
pub const ContentResolver_SYNC_EXTRAS_ACCOUNT : String = "account"

///|
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#SYNC_EXTRAS_DISCARD_LOCAL_DELETIONS>
pub const ContentResolver_SYNC_EXTRAS_DISCARD_LOCAL_DELETIONS : String = "discard_deletions"

///|
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#SYNC_EXTRAS_DO_NOT_RETRY>
pub const ContentResolver_SYNC_EXTRAS_DO_NOT_RETRY : String = "do_not_retry"

///|
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#SYNC_EXTRAS_EXPEDITED>
pub const ContentResolver_SYNC_EXTRAS_EXPEDITED : String = "expedited"

///|
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#SYNC_EXTRAS_FORCE>
pub const ContentResolver_SYNC_EXTRAS_FORCE : String = "force"

///|
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#SYNC_EXTRAS_IGNORE_BACKOFF>
pub const ContentResolver_SYNC_EXTRAS_IGNORE_BACKOFF : String = "ignore_backoff"

///|
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#SYNC_EXTRAS_IGNORE_SETTINGS>
pub const ContentResolver_SYNC_EXTRAS_IGNORE_SETTINGS : String = "ignore_settings"

///|
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#SYNC_EXTRAS_INITIALIZE>
pub const ContentResolver_SYNC_EXTRAS_INITIALIZE : String = "initialize"

///|
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#SYNC_EXTRAS_MANUAL>
pub const ContentResolver_SYNC_EXTRAS_MANUAL : String = "force"

///|
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#SYNC_EXTRAS_OVERRIDE_TOO_MANY_DELETIONS>
pub const ContentResolver_SYNC_EXTRAS_OVERRIDE_TOO_MANY_DELETIONS : String = "deletions_override"

///|
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#SYNC_EXTRAS_REQUIRE_CHARGING>
pub const ContentResolver_SYNC_EXTRAS_REQUIRE_CHARGING : String = "require_charging"

///|
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#SYNC_EXTRAS_SCHEDULE_AS_EXPEDITED_JOB>
pub const ContentResolver_SYNC_EXTRAS_SCHEDULE_AS_EXPEDITED_JOB : String = "schedule_as_expedited_job"

///|
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#SYNC_EXTRAS_UPLOAD>
pub const ContentResolver_SYNC_EXTRAS_UPLOAD : String = "upload"

///|
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#SYNC_OBSERVER_TYPE_ACTIVE>
pub const ContentResolver_SYNC_OBSERVER_TYPE_ACTIVE : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#SYNC_OBSERVER_TYPE_PENDING>
pub const ContentResolver_SYNC_OBSERVER_TYPE_PENDING : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#SYNC_OBSERVER_TYPE_SETTINGS>
pub const ContentResolver_SYNC_OBSERVER_TYPE_SETTINGS : Int32 = 1

///|
let m_content_resolver__acquire_content_provider_client : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentResolver", b"acquireContentProviderClient", b"(Landroid/net/Uri;)Landroid/content/ContentProviderClient;",
  false,
)

///|
/// Returns a `ContentProviderClient` that is associated with the `ContentProvider` that services the content at uri, starting the provider if necessary.
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#acquireContentProviderClient(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] ContentResolver::acquire_content_provider_client(
  self : ContentResolver,
  uri : T,
) -> ContentProviderClient? {
  let value = m_content_resolver__acquire_content_provider_client.invoke_obj_obj(
    self.0,
    uri.as_uri().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(ContentProviderClient::from_jobject(obj))
  }
}

///|
let m_content_resolver__acquire_content_provider_client_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentResolver", b"acquireContentProviderClient", b"(Ljava/lang/String;)Landroid/content/ContentProviderClient;",
  false,
)

///|
/// Returns a `ContentProviderClient` that is associated with the `ContentProvider` with the authority of name, starting the provider if necessary.
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#acquireContentProviderClient(java.lang.String)>
pub fn ContentResolver::acquire_content_provider_client_string(
  self : ContentResolver,
  name : String,
) -> ContentProviderClient? {
  let args = m_content_resolver__acquire_content_provider_client_string.borrow_args(
    1,
  )
  args.set_string(0, name)
  let value = m_content_resolver__acquire_content_provider_client_string.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_content_resolver__acquire_content_provider_client_string.release_args()
  match value {
    None => None
    Some(obj) => Some(ContentProviderClient::from_jobject(obj))
  }
}

///|
let m_content_resolver__acquire_unstable_content_provider_client : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentResolver", b"acquireUnstableContentProviderClient", b"(Landroid/net/Uri;)Landroid/content/ContentProviderClient;",
  false,
)

///|
/// Like `#acquireContentProviderClient(Uri)`, but for use when you do not trust the stability of the target content provider.
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#acquireUnstableContentProviderClient(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] ContentResolver::acquire_unstable_content_provider_client(
  self : ContentResolver,
  uri : T,
) -> ContentProviderClient? {
  let value = m_content_resolver__acquire_unstable_content_provider_client.invoke_obj_obj(
    self.0,
    uri.as_uri().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(ContentProviderClient::from_jobject(obj))
  }
}

///|
let m_content_resolver__acquire_unstable_content_provider_client_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentResolver", b"acquireUnstableContentProviderClient", b"(Ljava/lang/String;)Landroid/content/ContentProviderClient;",
  false,
)

///|
/// Like `#acquireContentProviderClient(String)`, but for use when you do not trust the stability of the target content provider.
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#acquireUnstableContentProviderClient(java.lang.String)>
pub fn ContentResolver::acquire_unstable_content_provider_client_string(
  self : ContentResolver,
  name : String,
) -> ContentProviderClient? {
  let args = m_content_resolver__acquire_unstable_content_provider_client_string.borrow_args(
    1,
  )
  args.set_string(0, name)
  let value = m_content_resolver__acquire_unstable_content_provider_client_string.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_content_resolver__acquire_unstable_content_provider_client_string.release_args()
  match value {
    None => None
    Some(obj) => Some(ContentProviderClient::from_jobject(obj))
  }
}

///|
let m_content_resolver__add_periodic_sync : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentResolver", b"addPeriodicSync", b"(Landroid/accounts/Account;Ljava/lang/String;Landroid/os/Bundle;J)V",
  true,
)

///|
/// Specifies that a sync should be requested with the specified the account, authority, and extras at the given frequency.
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#addPeriodicSync(android.accounts.Account,%20java.lang.String,%20android.os.Bundle,%20long)>
pub fn[T0 : @AndroidAccounts.IsAccount, T2 : @AndroidOs.IsBundle] ContentResolver::add_periodic_sync(
  account : T0,
  authority : String,
  extras : T2,
  poll_frequency : Int64,
) -> Unit {
  let args = m_content_resolver__add_periodic_sync.borrow_args(4)
  let held0 = account.as_account().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, authority)
  let held2 = extras.as_bundle().as_jobject()
  args.set_obj(2, held2)
  args.set_i64(3, poll_frequency)
  m_content_resolver__add_periodic_sync.invoke_static_void(args)
  args.drop_locals()
  m_content_resolver__add_periodic_sync.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
}

///|
let m_content_resolver__add_status_change_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentResolver", b"addStatusChangeListener", b"(ILandroid/content/SyncStatusObserver;)Ljava/lang/Object;",
  true,
)

///|
/// Request notifications when the different aspects of the SyncManager change.
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#addStatusChangeListener(int,%20android.content.SyncStatusObserver)>
pub fn[T : IsSyncStatusObserver] ContentResolver::add_status_change_listener(
  mask : Int32,
  callback : T,
) -> @JavaLang.Object? {
  let args = m_content_resolver__add_status_change_listener.borrow_args(2)
  args.set_i32(0, mask)
  let held1 = callback.as_sync_status_observer().as_jobject()
  args.set_obj(1, held1)
  let value = m_content_resolver__add_status_change_listener.invoke_static_obj(
    args,
  )
  m_content_resolver__add_status_change_listener.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_content_resolver__apply_batch : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentResolver", b"applyBatch", b"(Ljava/lang/String;Ljava/util/ArrayList;)[Landroid/content/ContentProviderResult;",
  false,
)

///|
/// Applies each of the `ContentProviderOperation` objects and returns an array of their results.
/// signature: (Ljava/lang/String;Ljava/util/ArrayList<Landroid/content/ContentProviderOperation;>;)[Landroid/content/ContentProviderResult;
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#applyBatch(java.lang.String,%20java.util.ArrayList)>
pub fn[T : @JavaUtil.IsArrayList] ContentResolver::apply_batch(
  self : ContentResolver,
  authority : String,
  operations : T,
) -> @JniRuntime.JObjectArray[ContentProviderResult] raise @JniRuntime.JniError {
  let args = m_content_resolver__apply_batch.borrow_args(2)
  args.set_string(0, authority)
  let held1 = operations.as_array_list().as_jobject()
  args.set_obj(1, held1)
  let value = m_content_resolver__apply_batch.invoke_obj(self.0, args)
  args.drop_locals()
  m_content_resolver__apply_batch.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}

///|
let m_content_resolver__bulk_insert : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentResolver", b"bulkInsert", b"(Landroid/net/Uri;[Landroid/content/ContentValues;)I",
  false,
)

///|
/// Inserts multiple rows into a table at the given URL.
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#bulkInsert(android.net.Uri,%20android.content.ContentValues[])>
pub fn[T : @AndroidNet.IsUri] ContentResolver::bulk_insert(
  self : ContentResolver,
  url : T,
  values : @JniRuntime.JObjectArray[ContentValues],
) -> Int32 {
  let args = m_content_resolver__bulk_insert.borrow_args(2)
  let held0 = url.as_uri().as_jobject()
  args.set_obj(0, held0)
  let held1 = values.as_jobject()
  args.set_obj(1, held1)
  let value = m_content_resolver__bulk_insert.invoke_i32(self.0, args)
  m_content_resolver__bulk_insert.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_content_resolver__call : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentResolver", b"call", b"(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;",
  false,
)

///|
/// Call a provider-defined method.
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#call(android.net.Uri,%20java.lang.String,%20java.lang.String,%20android.os.Bundle)>
pub fn[T0 : @AndroidNet.IsUri, T3 : @AndroidOs.IsBundle] ContentResolver::call(
  self : ContentResolver,
  uri : T0,
  method_ : String,
  arg : String?,
  extras : T3?,
) -> @AndroidOs.Bundle? {
  let args = m_content_resolver__call.borrow_args(4)
  let held0 = uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, method_)
  args.set_string_opt(2, arg)
  let held3 = match extras {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(3, held3)
  let value = m_content_resolver__call.invoke_obj(self.0, args)
  args.drop_locals()
  m_content_resolver__call.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
  }
}

///|
let m_content_resolver__call_string_string_string_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentResolver", b"call", b"(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#call(java.lang.String,%20java.lang.String,%20java.lang.String,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] ContentResolver::call_string_string_string_bundle(
  self : ContentResolver,
  authority : String,
  method_ : String,
  arg : String?,
  extras : T?,
) -> @AndroidOs.Bundle? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_content_resolver__call_string_string_string_bundle.borrow_args(4)
  args.set_string(0, authority)
  args.set_string(1, method_)
  args.set_string_opt(2, arg)
  let held3 = match extras {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(3, held3)
  let value = m_content_resolver__call_string_string_string_bundle.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_content_resolver__call_string_string_string_bundle.release_args()
  @JniRuntime.keepalive(held3)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
  }
}

///|
pub fn ContentResolver::call_string_string_string_bundle_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_content_resolver__cancel_sync : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentResolver", b"cancelSync", b"(Landroid/net/Uri;)V", false,
)

///|
/// Cancel any active or pending syncs that match the Uri.
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#cancelSync(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] ContentResolver::cancel_sync(
  self : ContentResolver,
  uri : T,
) -> Unit {
  m_content_resolver__cancel_sync.invoke_void_obj(
    self.0,
    uri.as_uri().as_jobject(),
  )
}

///|
let m_content_resolver__cancel_sync_account_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentResolver", b"cancelSync", b"(Landroid/accounts/Account;Ljava/lang/String;)V",
  true,
)

///|
/// Cancel any active or pending syncs that match account and authority.
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#cancelSync(android.accounts.Account,%20java.lang.String)>
pub fn[T : @AndroidAccounts.IsAccount] ContentResolver::cancel_sync_account_string(
  account : T,
  authority : String,
) -> Unit {
  let args = m_content_resolver__cancel_sync_account_string.borrow_args(2)
  let held0 = account.as_account().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, authority)
  m_content_resolver__cancel_sync_account_string.invoke_static_void(args)
  args.drop_locals()
  m_content_resolver__cancel_sync_account_string.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_content_resolver__cancel_sync_sync_request : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentResolver", b"cancelSync", b"(Landroid/content/SyncRequest;)V",
  true,
)

///|
/// Remove the specified sync.
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#cancelSync(android.content.SyncRequest)>
pub fn[T : IsSyncRequest] ContentResolver::cancel_sync_sync_request(
  request : T,
) -> Unit {
  m_content_resolver__cancel_sync_sync_request.invoke_static_void_obj(
    request.as_sync_request().as_jobject(),
  )
}

///|
let m_content_resolver__canonicalize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentResolver", b"canonicalize", b"(Landroid/net/Uri;)Landroid/net/Uri;",
  false,
)

///|
/// Transform the given url to a canonical representation of its referenced resource, which can be used across devices, persisted, backed up and restored, etc.
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#canonicalize(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] ContentResolver::canonicalize(
  self : ContentResolver,
  url : T,
) -> @AndroidNet.Uri? {
  let value = m_content_resolver__canonicalize.invoke_obj_obj(
    self.0,
    url.as_uri().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_content_resolver__current_sync : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentResolver", b"getCurrentSync", b"()Landroid/content/SyncInfo;",
  true,
)

///|
/// If a sync is active returns the information about it, otherwise returns null.
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#getCurrentSync()>
pub fn ContentResolver::current_sync() -> SyncInfo? {
  let value = m_content_resolver__current_sync.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(SyncInfo::from_jobject(obj))
  }
}

///|
let m_content_resolver__current_syncs : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentResolver", b"getCurrentSyncs", b"()Ljava/util/List;",
  true,
)

///|
/// Returns a list with information about all the active syncs.
/// signature: ()Ljava/util/List<Landroid/content/SyncInfo;>;
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#getCurrentSyncs()>
pub fn ContentResolver::current_syncs() -> @JavaUtil.List[SyncInfo]? {
  let value = m_content_resolver__current_syncs.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
let m_content_resolver__delete : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentResolver", b"delete", b"(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I",
  false,
)

///|
/// Deletes row(s) specified by a content URI.
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#delete(android.net.Uri,%20java.lang.String,%20java.lang.String[])>
pub fn[T : @AndroidNet.IsUri] ContentResolver::delete(
  self : ContentResolver,
  url : T,
  where_ : String?,
  selection_args : @JniRuntime.JObjectArray[@JavaLang.JString]?,
) -> Int32 {
  let args = m_content_resolver__delete.borrow_args(3)
  let held0 = url.as_uri().as_jobject()
  args.set_obj(0, held0)
  args.set_string_opt(1, where_)
  let held2 = match selection_args {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_content_resolver__delete.invoke_i32(self.0, args)
  args.drop_locals()
  m_content_resolver__delete.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_content_resolver__delete_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentResolver", b"delete", b"(Landroid/net/Uri;Landroid/os/Bundle;)I",
  false,
)

///|
/// Deletes row(s) specified by a content URI.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#delete(android.net.Uri,%20android.os.Bundle)>
pub fn[T0 : @AndroidNet.IsUri, T1 : @AndroidOs.IsBundle] ContentResolver::delete_bundle(
  self : ContentResolver,
  url : T0,
  extras : T1?,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_content_resolver__delete_bundle.borrow_args(2)
  let held0 = url.as_uri().as_jobject()
  args.set_obj(0, held0)
  let held1 = match extras {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_content_resolver__delete_bundle.invoke_i32(self.0, args)
  m_content_resolver__delete_bundle.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn ContentResolver::delete_bundle_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_content_resolver__get_is_syncable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentResolver", b"getIsSyncable", b"(Landroid/accounts/Account;Ljava/lang/String;)I",
  true,
)

///|
/// Check if this account/provider is syncable.
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#getIsSyncable(android.accounts.Account,%20java.lang.String)>
pub fn[T : @AndroidAccounts.IsAccount] ContentResolver::get_is_syncable(
  account : T,
  authority : String,
) -> Int32 {
  let args = m_content_resolver__get_is_syncable.borrow_args(2)
  let held0 = account.as_account().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, authority)
  let value = m_content_resolver__get_is_syncable.invoke_static_i32(args)
  args.drop_locals()
  m_content_resolver__get_is_syncable.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_content_resolver__get_periodic_syncs : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentResolver", b"getPeriodicSyncs", b"(Landroid/accounts/Account;Ljava/lang/String;)Ljava/util/List;",
  true,
)

///|
/// Get the list of information about the periodic syncs for the given account and authority.
/// signature: (Landroid/accounts/Account;Ljava/lang/String;)Ljava/util/List<Landroid/content/PeriodicSync;>;
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#getPeriodicSyncs(android.accounts.Account,%20java.lang.String)>
pub fn[T : @AndroidAccounts.IsAccount] ContentResolver::get_periodic_syncs(
  account : T,
  authority : String,
) -> @JavaUtil.List[PeriodicSync]? {
  let args = m_content_resolver__get_periodic_syncs.borrow_args(2)
  let held0 = account.as_account().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, authority)
  let value = m_content_resolver__get_periodic_syncs.invoke_static_obj(args)
  args.drop_locals()
  m_content_resolver__get_periodic_syncs.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
let m_content_resolver__get_stream_types : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentResolver", b"getStreamTypes", b"(Landroid/net/Uri;Ljava/lang/String;)[Ljava/lang/String;",
  false,
)

///|
/// Query for the possible MIME types for the representations the given content URL can be returned when opened as as stream with `#openTypedAssetFileDescriptor`.
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#getStreamTypes(android.net.Uri,%20java.lang.String)>
pub fn[T : @AndroidNet.IsUri] ContentResolver::get_stream_types(
  self : ContentResolver,
  url : T,
  mime_type_filter : String,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let args = m_content_resolver__get_stream_types.borrow_args(2)
  let held0 = url.as_uri().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, mime_type_filter)
  let value = m_content_resolver__get_stream_types.invoke_obj(self.0, args)
  args.drop_locals()
  m_content_resolver__get_stream_types.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_content_resolver__get_sync_automatically : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentResolver", b"getSyncAutomatically", b"(Landroid/accounts/Account;Ljava/lang/String;)Z",
  true,
)

///|
/// Check if the provider should be synced when a network tickle is received
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#getSyncAutomatically(android.accounts.Account,%20java.lang.String)>
pub fn[T : @AndroidAccounts.IsAccount] ContentResolver::get_sync_automatically(
  account : T,
  authority : String,
) -> Bool {
  let args = m_content_resolver__get_sync_automatically.borrow_args(2)
  let held0 = account.as_account().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, authority)
  let value = m_content_resolver__get_sync_automatically.invoke_static_bool(
    args,
  )
  args.drop_locals()
  m_content_resolver__get_sync_automatically.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_content_resolver__get_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentResolver", b"getType", b"(Landroid/net/Uri;)Ljava/lang/String;",
  false,
)

///|
/// Return the MIME type of the given content URL.
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#getType(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] ContentResolver::get_type(
  self : ContentResolver,
  url : T,
) -> String? {
  let value = m_content_resolver__get_type.invoke_string_obj(
    self.0,
    url.as_uri().as_jobject(),
  )
  value
}

///|
let m_content_resolver__get_type_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentResolver", b"getTypeInfo", b"(Ljava/lang/String;)Landroid/content/ContentResolver$MimeTypeInfo;",
  false,
)

///|
/// Return a detailed description of the given MIME type, including an icon and label that describe the type.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#getTypeInfo(java.lang.String)>
pub fn ContentResolver::get_type_info(
  self : ContentResolver,
  mime_type : String,
) -> ContentResolver_MimeTypeInfo raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_content_resolver__get_type_info.borrow_args(1)
  args.set_string(0, mime_type)
  let value = m_content_resolver__get_type_info.invoke_obj(self.0, args)
  args.drop_locals()
  m_content_resolver__get_type_info.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ContentResolver_MimeTypeInfo::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ContentResolver_MimeTypeInfo::from_jobject(obj)
  }
}

///|
pub fn ContentResolver::get_type_info_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_content_resolver__insert : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentResolver", b"insert", b"(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;",
  false,
)

///|
/// Inserts a row into a table at the given URL.
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#insert(android.net.Uri,%20android.content.ContentValues)>
pub fn[T0 : @AndroidNet.IsUri, T1 : IsContentValues] ContentResolver::insert(
  self : ContentResolver,
  url : T0,
  values : T1?,
) -> @AndroidNet.Uri? {
  let held1 = match values {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_content_values().as_jobject()
  }
  let value = m_content_resolver__insert.invoke_obj_obj_obj(
    self.0,
    url.as_uri().as_jobject(),
    held1,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_content_resolver__insert_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentResolver", b"insert", b"(Landroid/net/Uri;Landroid/content/ContentValues;Landroid/os/Bundle;)Landroid/net/Uri;",
  false,
)

///|
/// Inserts a row into a table at the given URL.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#insert(android.net.Uri,%20android.content.ContentValues,%20android.os.Bundle)>
pub fn[T0 : @AndroidNet.IsUri, T1 : IsContentValues, T2 : @AndroidOs.IsBundle] ContentResolver::insert_bundle(
  self : ContentResolver,
  url : T0,
  values : T1?,
  extras : T2?,
) -> @AndroidNet.Uri? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_content_resolver__insert_bundle.borrow_args(3)
  let held0 = url.as_uri().as_jobject()
  args.set_obj(0, held0)
  let held1 = match values {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_content_values().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = match extras {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_content_resolver__insert_bundle.invoke_obj(self.0, args)
  m_content_resolver__insert_bundle.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
pub fn ContentResolver::insert_bundle_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_content_resolver__is_sync_active : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentResolver", b"isSyncActive", b"(Landroid/accounts/Account;Ljava/lang/String;)Z",
  true,
)

///|
/// Returns true if there is currently a sync operation for the given account or authority actively being processed.
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#isSyncActive(android.accounts.Account,%20java.lang.String)>
pub fn[T : @AndroidAccounts.IsAccount] ContentResolver::is_sync_active(
  account : T,
  authority : String,
) -> Bool {
  let args = m_content_resolver__is_sync_active.borrow_args(2)
  let held0 = account.as_account().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, authority)
  let value = m_content_resolver__is_sync_active.invoke_static_bool(args)
  args.drop_locals()
  m_content_resolver__is_sync_active.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_content_resolver__is_sync_pending : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentResolver", b"isSyncPending", b"(Landroid/accounts/Account;Ljava/lang/String;)Z",
  true,
)

///|
/// Return true if the pending status is true of any matching authorities.
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#isSyncPending(android.accounts.Account,%20java.lang.String)>
pub fn[T : @AndroidAccounts.IsAccount] ContentResolver::is_sync_pending(
  account : T,
  authority : String,
) -> Bool {
  let args = m_content_resolver__is_sync_pending.borrow_args(2)
  let held0 = account.as_account().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, authority)
  let value = m_content_resolver__is_sync_pending.invoke_static_bool(args)
  args.drop_locals()
  m_content_resolver__is_sync_pending.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_content_resolver__load_thumbnail : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentResolver", b"loadThumbnail", b"(Landroid/net/Uri;Landroid/util/Size;Landroid/os/CancellationSignal;)Landroid/graphics/Bitmap;",
  false,
)

///|
/// Convenience method that efficiently loads a visual thumbnail for the given `Uri`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#loadThumbnail(android.net.Uri,%20android.util.Size,%20android.os.CancellationSignal)>
pub fn[
  T0 : @AndroidNet.IsUri,
  T1 : @AndroidUtil.IsSize,
  T2 : @AndroidOs.IsCancellationSignal,
] ContentResolver::load_thumbnail(
  self : ContentResolver,
  uri : T0,
  size : T1,
  signal : T2?,
) -> @AndroidGraphics.Bitmap raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_content_resolver__load_thumbnail.borrow_args(3)
  let held0 = uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  let held1 = size.as_size().as_jobject()
  args.set_obj(1, held1)
  let held2 = match signal {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_cancellation_signal().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_content_resolver__load_thumbnail.invoke_obj(self.0, args)
  m_content_resolver__load_thumbnail.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Bitmap::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Bitmap::from_jobject(obj)
  }
}

///|
pub fn ContentResolver::load_thumbnail_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_content_resolver__master_sync_automatically : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentResolver", b"getMasterSyncAutomatically", b"()Z", true,
)

///|
/// Gets the global auto-sync setting that applies to all the providers and accounts.
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#getMasterSyncAutomatically()>
pub fn ContentResolver::master_sync_automatically() -> Bool {
  let value = m_content_resolver__master_sync_automatically.invoke_static_bool_0()
  value
}

///|
let m_content_resolver__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentResolver", b"<init>", b"(Landroid/content/Context;)V",
  false,
)

///|
/// Note: passing a `null` context here could lead to unexpected behavior in certain ContentResolver APIs so it is highly recommended to pass a non-null context here.
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#ContentResolver(android.content.Context)>
pub fn[T : IsContext] ContentResolver::new(context : T?) -> ContentResolver {
  let held0 = match context {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_context().as_jobject()
  }
  let made = m_content_resolver__new.invoke_new_obj(held0)
  match made {
    Some(obj) => ContentResolver::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ContentResolver::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_content_resolver__notify_change : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentResolver", b"notifyChange", b"(Landroid/net/Uri;Landroid/database/ContentObserver;)V",
  false,
)

///|
/// Notify registered observers that a row was updated and attempt to sync changes to the network.
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#notifyChange(android.net.Uri,%20android.database.ContentObserver)>
pub fn[T : @AndroidNet.IsUri] ContentResolver::notify_change(
  self : ContentResolver,
  uri : T,
  observer : @JniRuntime.JObject?,
) -> Unit {
  let held1 = match observer {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_jobject()
  }
  m_content_resolver__notify_change.invoke_void_obj_obj(
    self.0,
    uri.as_uri().as_jobject(),
    held1,
  )
}

///|
let m_content_resolver__notify_change_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentResolver", b"notifyChange", b"(Landroid/net/Uri;Landroid/database/ContentObserver;Z)V",
  false,
)

///|
/// Notify registered observers that a row was updated.
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#notifyChange(android.net.Uri,%20android.database.ContentObserver,%20boolean)>
pub fn[T : @AndroidNet.IsUri] ContentResolver::notify_change_bool(
  self : ContentResolver,
  uri : T,
  observer : @JniRuntime.JObject?,
  sync_to_network : Bool,
) -> Unit {
  let args = m_content_resolver__notify_change_bool.borrow_args(3)
  let held0 = uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  let held1 = match observer {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_jobject()
  }
  args.set_obj(1, held1)
  args.set_bool(2, sync_to_network)
  m_content_resolver__notify_change_bool.invoke_void(self.0, args)
  m_content_resolver__notify_change_bool.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_content_resolver__notify_change_collection_content_observer_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentResolver", b"notifyChange", b"(Ljava/util/Collection;Landroid/database/ContentObserver;I)V",
  false,
)

///|
/// Notify registered observers that several rows have been updated.
/// signature: (Ljava/util/Collection<Landroid/net/Uri;>;Landroid/database/ContentObserver;I)V
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#notifyChange(java.util.Collection,%20android.database.ContentObserver,%20int)>
pub fn[T : @JavaUtil.IsCollection] ContentResolver::notify_change_collection_content_observer_int(
  self : ContentResolver,
  uris : T,
  observer : @JniRuntime.JObject?,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_content_resolver__notify_change_collection_content_observer_int.borrow_args(
    3,
  )
  let held0 = uris.as_collection().as_jobject()
  args.set_obj(0, held0)
  let held1 = match observer {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_jobject()
  }
  args.set_obj(1, held1)
  args.set_i32(2, flags)
  m_content_resolver__notify_change_collection_content_observer_int.invoke_void(
    self.0,
    args,
  )
  m_content_resolver__notify_change_collection_content_observer_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
pub fn ContentResolver::notify_change_collection_content_observer_int_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_content_resolver__notify_change_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentResolver", b"notifyChange", b"(Landroid/net/Uri;Landroid/database/ContentObserver;I)V",
  false,
)

///|
/// Notify registered observers that a row was updated.
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#notifyChange(android.net.Uri,%20android.database.ContentObserver,%20int)>
pub fn[T : @AndroidNet.IsUri] ContentResolver::notify_change_int(
  self : ContentResolver,
  uri : T,
  observer : @JniRuntime.JObject?,
  flags : Int32,
) -> Unit {
  let args = m_content_resolver__notify_change_int.borrow_args(3)
  let held0 = uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  let held1 = match observer {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_jobject()
  }
  args.set_obj(1, held1)
  args.set_i32(2, flags)
  m_content_resolver__notify_change_int.invoke_void(self.0, args)
  m_content_resolver__notify_change_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_content_resolver__open_asset_file : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentResolver", b"openAssetFile", b"(Landroid/net/Uri;Ljava/lang/String;Landroid/os/CancellationSignal;)Landroid/content/res/AssetFileDescriptor;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#openAssetFile(android.net.Uri,%20java.lang.String,%20android.os.CancellationSignal)>
pub fn[T0 : @AndroidNet.IsUri, T2 : @AndroidOs.IsCancellationSignal] ContentResolver::open_asset_file(
  self : ContentResolver,
  uri : T0,
  mode : String,
  signal : T2?,
) -> @AndroidContentRes.AssetFileDescriptor? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_content_resolver__open_asset_file.borrow_args(3)
  let held0 = uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, mode)
  let held2 = match signal {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_cancellation_signal().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_content_resolver__open_asset_file.invoke_obj(self.0, args)
  args.drop_locals()
  m_content_resolver__open_asset_file.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@AndroidContentRes.AssetFileDescriptor::from_jobject(obj))
  }
}

///|
pub fn ContentResolver::open_asset_file_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_content_resolver__open_asset_file_descriptor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentResolver", b"openAssetFileDescriptor", b"(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/res/AssetFileDescriptor;",
  false,
)

///|
/// Open a raw file descriptor to access data under a URI.
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#openAssetFileDescriptor(android.net.Uri,%20java.lang.String)>
pub fn[T : @AndroidNet.IsUri] ContentResolver::open_asset_file_descriptor(
  self : ContentResolver,
  uri : T,
  mode : String,
) -> @AndroidContentRes.AssetFileDescriptor? raise @JniRuntime.JniError {
  let args = m_content_resolver__open_asset_file_descriptor.borrow_args(2)
  let held0 = uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, mode)
  let value = m_content_resolver__open_asset_file_descriptor.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_content_resolver__open_asset_file_descriptor.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@AndroidContentRes.AssetFileDescriptor::from_jobject(obj))
  }
}

///|
let m_content_resolver__open_asset_file_descriptor_cancellation_signal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentResolver", b"openAssetFileDescriptor", b"(Landroid/net/Uri;Ljava/lang/String;Landroid/os/CancellationSignal;)Landroid/content/res/AssetFileDescriptor;",
  false,
)

///|
/// Open a raw file descriptor to access data under a URI.
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#openAssetFileDescriptor(android.net.Uri,%20java.lang.String,%20android.os.CancellationSignal)>
pub fn[T0 : @AndroidNet.IsUri, T2 : @AndroidOs.IsCancellationSignal] ContentResolver::open_asset_file_descriptor_cancellation_signal(
  self : ContentResolver,
  uri : T0,
  mode : String,
  cancellation_signal : T2?,
) -> @AndroidContentRes.AssetFileDescriptor? raise @JniRuntime.JniError {
  let args = m_content_resolver__open_asset_file_descriptor_cancellation_signal.borrow_args(
    3,
  )
  let held0 = uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, mode)
  let held2 = match cancellation_signal {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_cancellation_signal().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_content_resolver__open_asset_file_descriptor_cancellation_signal.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_content_resolver__open_asset_file_descriptor_cancellation_signal.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@AndroidContentRes.AssetFileDescriptor::from_jobject(obj))
  }
}

///|
let m_content_resolver__open_file : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentResolver", b"openFile", b"(Landroid/net/Uri;Ljava/lang/String;Landroid/os/CancellationSignal;)Landroid/os/ParcelFileDescriptor;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#openFile(android.net.Uri,%20java.lang.String,%20android.os.CancellationSignal)>
pub fn[T0 : @AndroidNet.IsUri, T2 : @AndroidOs.IsCancellationSignal] ContentResolver::open_file(
  self : ContentResolver,
  uri : T0,
  mode : String,
  signal : T2?,
) -> @AndroidOs.ParcelFileDescriptor? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_content_resolver__open_file.borrow_args(3)
  let held0 = uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, mode)
  let held2 = match signal {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_cancellation_signal().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_content_resolver__open_file.invoke_obj(self.0, args)
  args.drop_locals()
  m_content_resolver__open_file.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.ParcelFileDescriptor::from_jobject(obj))
  }
}

///|
pub fn ContentResolver::open_file_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_content_resolver__open_file_descriptor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentResolver", b"openFileDescriptor", b"(Landroid/net/Uri;Ljava/lang/String;)Landroid/os/ParcelFileDescriptor;",
  false,
)

///|
/// Open a raw file descriptor to access data under a URI.
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#openFileDescriptor(android.net.Uri,%20java.lang.String)>
pub fn[T : @AndroidNet.IsUri] ContentResolver::open_file_descriptor(
  self : ContentResolver,
  uri : T,
  mode : String,
) -> @AndroidOs.ParcelFileDescriptor? raise @JniRuntime.JniError {
  let args = m_content_resolver__open_file_descriptor.borrow_args(2)
  let held0 = uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, mode)
  let value = m_content_resolver__open_file_descriptor.invoke_obj(self.0, args)
  args.drop_locals()
  m_content_resolver__open_file_descriptor.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.ParcelFileDescriptor::from_jobject(obj))
  }
}

///|
let m_content_resolver__open_file_descriptor_cancellation_signal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentResolver", b"openFileDescriptor", b"(Landroid/net/Uri;Ljava/lang/String;Landroid/os/CancellationSignal;)Landroid/os/ParcelFileDescriptor;",
  false,
)

///|
/// Open a raw file descriptor to access data under a URI.
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#openFileDescriptor(android.net.Uri,%20java.lang.String,%20android.os.CancellationSignal)>
pub fn[T0 : @AndroidNet.IsUri, T2 : @AndroidOs.IsCancellationSignal] ContentResolver::open_file_descriptor_cancellation_signal(
  self : ContentResolver,
  uri : T0,
  mode : String,
  cancellation_signal : T2?,
) -> @AndroidOs.ParcelFileDescriptor? raise @JniRuntime.JniError {
  let args = m_content_resolver__open_file_descriptor_cancellation_signal.borrow_args(
    3,
  )
  let held0 = uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, mode)
  let held2 = match cancellation_signal {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_cancellation_signal().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_content_resolver__open_file_descriptor_cancellation_signal.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_content_resolver__open_file_descriptor_cancellation_signal.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.ParcelFileDescriptor::from_jobject(obj))
  }
}

///|
let m_content_resolver__open_input_stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentResolver", b"openInputStream", b"(Landroid/net/Uri;)Ljava/io/InputStream;",
  false,
)

///|
/// Open a stream on to the content associated with a content URI.
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#openInputStream(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] ContentResolver::open_input_stream(
  self : ContentResolver,
  uri : T,
) -> @JavaIo.InputStream? raise @JniRuntime.JniError {
  let value = m_content_resolver__open_input_stream.invoke_obj_obj(
    self.0,
    uri.as_uri().as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaIo.InputStream::from_jobject(obj))
  }
}

///|
let m_content_resolver__open_output_stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentResolver", b"openOutputStream", b"(Landroid/net/Uri;)Ljava/io/OutputStream;",
  false,
)

///|
/// Synonym for `#openOutputStream(Uri, String)` openOutputStream(uri, "w")}.
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#openOutputStream(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] ContentResolver::open_output_stream(
  self : ContentResolver,
  uri : T,
) -> @JavaIo.OutputStream? raise @JniRuntime.JniError {
  let value = m_content_resolver__open_output_stream.invoke_obj_obj(
    self.0,
    uri.as_uri().as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaIo.OutputStream::from_jobject(obj))
  }
}

///|
let m_content_resolver__open_output_stream_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentResolver", b"openOutputStream", b"(Landroid/net/Uri;Ljava/lang/String;)Ljava/io/OutputStream;",
  false,
)

///|
/// Open a stream on to the content associated with a content URI.
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#openOutputStream(android.net.Uri,%20java.lang.String)>
pub fn[T : @AndroidNet.IsUri] ContentResolver::open_output_stream_string(
  self : ContentResolver,
  uri : T,
  mode : String,
) -> @JavaIo.OutputStream? raise @JniRuntime.JniError {
  let args = m_content_resolver__open_output_stream_string.borrow_args(2)
  let held0 = uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, mode)
  let value = m_content_resolver__open_output_stream_string.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_content_resolver__open_output_stream_string.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaIo.OutputStream::from_jobject(obj))
  }
}

///|
let m_content_resolver__open_typed_asset_file : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentResolver", b"openTypedAssetFile", b"(Landroid/net/Uri;Ljava/lang/String;Landroid/os/Bundle;Landroid/os/CancellationSignal;)Landroid/content/res/AssetFileDescriptor;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#openTypedAssetFile(android.net.Uri,%20java.lang.String,%20android.os.Bundle,%20android.os.CancellationSignal)>
pub fn[
  T0 : @AndroidNet.IsUri,
  T2 : @AndroidOs.IsBundle,
  T3 : @AndroidOs.IsCancellationSignal,
] ContentResolver::open_typed_asset_file(
  self : ContentResolver,
  uri : T0,
  mime_type_filter : String,
  opts : T2?,
  signal : T3?,
) -> @AndroidContentRes.AssetFileDescriptor? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_content_resolver__open_typed_asset_file.borrow_args(4)
  let held0 = uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, mime_type_filter)
  let held2 = match opts {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(2, held2)
  let held3 = match signal {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_cancellation_signal().as_jobject()
  }
  args.set_obj(3, held3)
  let value = m_content_resolver__open_typed_asset_file.invoke_obj(self.0, args)
  args.drop_locals()
  m_content_resolver__open_typed_asset_file.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@AndroidContentRes.AssetFileDescriptor::from_jobject(obj))
  }
}

///|
pub fn ContentResolver::open_typed_asset_file_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_content_resolver__open_typed_asset_file_descriptor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentResolver", b"openTypedAssetFileDescriptor", b"(Landroid/net/Uri;Ljava/lang/String;Landroid/os/Bundle;)Landroid/content/res/AssetFileDescriptor;",
  false,
)

///|
/// Open a raw file descriptor to access (potentially type transformed) data from a "content:" URI.
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#openTypedAssetFileDescriptor(android.net.Uri,%20java.lang.String,%20android.os.Bundle)>
pub fn[T0 : @AndroidNet.IsUri, T2 : @AndroidOs.IsBundle] ContentResolver::open_typed_asset_file_descriptor(
  self : ContentResolver,
  uri : T0,
  mime_type : String,
  opts : T2?,
) -> @AndroidContentRes.AssetFileDescriptor? raise @JniRuntime.JniError {
  let args = m_content_resolver__open_typed_asset_file_descriptor.borrow_args(3)
  let held0 = uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, mime_type)
  let held2 = match opts {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_content_resolver__open_typed_asset_file_descriptor.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_content_resolver__open_typed_asset_file_descriptor.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@AndroidContentRes.AssetFileDescriptor::from_jobject(obj))
  }
}

///|
let m_content_resolver__open_typed_asset_file_descriptor_cancellation_signal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentResolver", b"openTypedAssetFileDescriptor", b"(Landroid/net/Uri;Ljava/lang/String;Landroid/os/Bundle;Landroid/os/CancellationSignal;)Landroid/content/res/AssetFileDescriptor;",
  false,
)

///|
/// Open a raw file descriptor to access (potentially type transformed) data from a "content:" URI.
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#openTypedAssetFileDescriptor(android.net.Uri,%20java.lang.String,%20android.os.Bundle,%20android.os.CancellationSignal)>
pub fn[
  T0 : @AndroidNet.IsUri,
  T2 : @AndroidOs.IsBundle,
  T3 : @AndroidOs.IsCancellationSignal,
] ContentResolver::open_typed_asset_file_descriptor_cancellation_signal(
  self : ContentResolver,
  uri : T0,
  mime_type : String,
  opts : T2?,
  cancellation_signal : T3?,
) -> @AndroidContentRes.AssetFileDescriptor? raise @JniRuntime.JniError {
  let args = m_content_resolver__open_typed_asset_file_descriptor_cancellation_signal.borrow_args(
    4,
  )
  let held0 = uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, mime_type)
  let held2 = match opts {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(2, held2)
  let held3 = match cancellation_signal {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_cancellation_signal().as_jobject()
  }
  args.set_obj(3, held3)
  let value = m_content_resolver__open_typed_asset_file_descriptor_cancellation_signal.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_content_resolver__open_typed_asset_file_descriptor_cancellation_signal.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@AndroidContentRes.AssetFileDescriptor::from_jobject(obj))
  }
}

///|
let m_content_resolver__outgoing_persisted_uri_permissions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentResolver", b"getOutgoingPersistedUriPermissions", b"()Ljava/util/List;",
  false,
)

///|
/// Return list of all persisted URI permission grants that are hosted by the calling app.
/// signature: ()Ljava/util/List<Landroid/content/UriPermission;>;
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#getOutgoingPersistedUriPermissions()>
pub fn ContentResolver::outgoing_persisted_uri_permissions(
  self : ContentResolver,
) -> @JavaUtil.List[UriPermission] {
  let value = m_content_resolver__outgoing_persisted_uri_permissions.invoke_obj_0(
    self.0,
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
let m_content_resolver__persisted_uri_permissions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentResolver", b"getPersistedUriPermissions", b"()Ljava/util/List;",
  false,
)

///|
/// Return list of all URI permission grants that have been persisted by the calling app.
/// signature: ()Ljava/util/List<Landroid/content/UriPermission;>;
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#getPersistedUriPermissions()>
pub fn ContentResolver::persisted_uri_permissions(
  self : ContentResolver,
) -> @JavaUtil.List[UriPermission] {
  let value = m_content_resolver__persisted_uri_permissions.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_content_resolver__query : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentResolver", b"query", b"(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;",
  false,
)

///|
/// Query the given URI, returning a `Cursor` over the result set.
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#query(android.net.Uri,%20java.lang.String[],%20java.lang.String,%20java.lang.String[],%20java.lang.String)>
pub fn[T : @AndroidNet.IsUri] ContentResolver::query(
  self : ContentResolver,
  uri : T,
  projection : @JniRuntime.JObjectArray[@JavaLang.JString]?,
  selection : String?,
  selection_args : @JniRuntime.JObjectArray[@JavaLang.JString]?,
  sort_order : String?,
) -> @JniRuntime.JObject? {
  let args = m_content_resolver__query.borrow_args(5)
  let held0 = uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  let held1 = match projection {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(1, held1)
  args.set_string_opt(2, selection)
  let held3 = match selection_args {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(3, held3)
  args.set_string_opt(4, sort_order)
  let value = m_content_resolver__query.invoke_obj(self.0, args)
  args.drop_locals()
  m_content_resolver__query.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let m_content_resolver__query_bundle_cancellation_signal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentResolver", b"query", b"(Landroid/net/Uri;[Ljava/lang/String;Landroid/os/Bundle;Landroid/os/CancellationSignal;)Landroid/database/Cursor;",
  false,
)

///|
/// Query the given URI, returning a `Cursor` over the result set with support for cancellation.
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#query(android.net.Uri,%20java.lang.String[],%20android.os.Bundle,%20android.os.CancellationSignal)>
pub fn[
  T0 : @AndroidNet.IsUri,
  T2 : @AndroidOs.IsBundle,
  T3 : @AndroidOs.IsCancellationSignal,
] ContentResolver::query_bundle_cancellation_signal(
  self : ContentResolver,
  uri : T0,
  projection : @JniRuntime.JObjectArray[@JavaLang.JString]?,
  query_args : T2?,
  cancellation_signal : T3?,
) -> @JniRuntime.JObject? {
  let args = m_content_resolver__query_bundle_cancellation_signal.borrow_args(4)
  let held0 = uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  let held1 = match projection {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = match query_args {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(2, held2)
  let held3 = match cancellation_signal {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_cancellation_signal().as_jobject()
  }
  args.set_obj(3, held3)
  let value = m_content_resolver__query_bundle_cancellation_signal.invoke_obj(
    self.0,
    args,
  )
  m_content_resolver__query_bundle_cancellation_signal.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let m_content_resolver__query_cancellation_signal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentResolver", b"query", b"(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Landroid/os/CancellationSignal;)Landroid/database/Cursor;",
  false,
)

///|
/// Query the given URI, returning a `Cursor` over the result set with optional support for cancellation.
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#query(android.net.Uri,%20java.lang.String[],%20java.lang.String,%20java.lang.String[],%20java.lang.String,%20android.os.CancellationSignal)>
pub fn[T0 : @AndroidNet.IsUri, T5 : @AndroidOs.IsCancellationSignal] ContentResolver::query_cancellation_signal(
  self : ContentResolver,
  uri : T0,
  projection : @JniRuntime.JObjectArray[@JavaLang.JString]?,
  selection : String?,
  selection_args : @JniRuntime.JObjectArray[@JavaLang.JString]?,
  sort_order : String?,
  cancellation_signal : T5?,
) -> @JniRuntime.JObject? {
  let args = m_content_resolver__query_cancellation_signal.borrow_args(6)
  let held0 = uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  let held1 = match projection {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(1, held1)
  args.set_string_opt(2, selection)
  let held3 = match selection_args {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(3, held3)
  args.set_string_opt(4, sort_order)
  let held5 = match cancellation_signal {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_cancellation_signal().as_jobject()
  }
  args.set_obj(5, held5)
  let value = m_content_resolver__query_cancellation_signal.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_content_resolver__query_cancellation_signal.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held5)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let m_content_resolver__refresh : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentResolver", b"refresh", b"(Landroid/net/Uri;Landroid/os/Bundle;Landroid/os/CancellationSignal;)Z",
  false,
)

///|
/// This allows clients to request an explicit refresh of content identified by `uri`.
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#refresh(android.net.Uri,%20android.os.Bundle,%20android.os.CancellationSignal)>
pub fn[
  T0 : @AndroidNet.IsUri,
  T1 : @AndroidOs.IsBundle,
  T2 : @AndroidOs.IsCancellationSignal,
] ContentResolver::refresh(
  self : ContentResolver,
  url : T0,
  extras : T1?,
  cancellation_signal : T2?,
) -> Bool {
  let args = m_content_resolver__refresh.borrow_args(3)
  let held0 = url.as_uri().as_jobject()
  args.set_obj(0, held0)
  let held1 = match extras {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = match cancellation_signal {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_cancellation_signal().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_content_resolver__refresh.invoke_bool(self.0, args)
  m_content_resolver__refresh.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_content_resolver__register_content_observer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentResolver", b"registerContentObserver", b"(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V",
  false,
)

///|
/// Register an observer class that gets callbacks when data identified by a given content URI changes.
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#registerContentObserver(android.net.Uri,%20boolean,%20android.database.ContentObserver)>
pub fn[T : @AndroidNet.IsUri] ContentResolver::register_content_observer(
  self : ContentResolver,
  uri : T,
  notify_for_descendants : Bool,
  observer : @JniRuntime.JObject,
) -> Unit {
  let args = m_content_resolver__register_content_observer.borrow_args(3)
  let held0 = uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, notify_for_descendants)
  let held2 = observer.as_jobject()
  args.set_obj(2, held2)
  m_content_resolver__register_content_observer.invoke_void(self.0, args)
  m_content_resolver__register_content_observer.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
}

///|
let m_content_resolver__release_persistable_uri_permission : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentResolver", b"releasePersistableUriPermission", b"(Landroid/net/Uri;I)V",
  false,
)

///|
/// Relinquish a persisted URI permission grant.
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#releasePersistableUriPermission(android.net.Uri,%20int)>
pub fn[T : @AndroidNet.IsUri] ContentResolver::release_persistable_uri_permission(
  self : ContentResolver,
  uri : T,
  mode_flags : Int32,
) -> Unit {
  m_content_resolver__release_persistable_uri_permission.invoke_void_obj_i32(
    self.0,
    uri.as_uri().as_jobject(),
    mode_flags,
  )
}

///|
let m_content_resolver__remove_periodic_sync : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentResolver", b"removePeriodicSync", b"(Landroid/accounts/Account;Ljava/lang/String;Landroid/os/Bundle;)V",
  true,
)

///|
/// Remove a periodic sync.
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#removePeriodicSync(android.accounts.Account,%20java.lang.String,%20android.os.Bundle)>
pub fn[T0 : @AndroidAccounts.IsAccount, T2 : @AndroidOs.IsBundle] ContentResolver::remove_periodic_sync(
  account : T0,
  authority : String,
  extras : T2,
) -> Unit {
  let args = m_content_resolver__remove_periodic_sync.borrow_args(3)
  let held0 = account.as_account().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, authority)
  let held2 = extras.as_bundle().as_jobject()
  args.set_obj(2, held2)
  m_content_resolver__remove_periodic_sync.invoke_static_void(args)
  args.drop_locals()
  m_content_resolver__remove_periodic_sync.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
}

///|
let m_content_resolver__remove_status_change_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentResolver", b"removeStatusChangeListener", b"(Ljava/lang/Object;)V",
  true,
)

///|
/// Remove a previously registered status change listener.
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#removeStatusChangeListener(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ContentResolver::remove_status_change_listener(
  handle : T,
) -> Unit {
  m_content_resolver__remove_status_change_listener.invoke_static_void_obj(
    handle.as_object().as_jobject(),
  )
}

///|
let m_content_resolver__request_sync : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentResolver", b"requestSync", b"(Landroid/accounts/Account;Ljava/lang/String;Landroid/os/Bundle;)V",
  true,
)

///|
/// Start an asynchronous sync operation.
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#requestSync(android.accounts.Account,%20java.lang.String,%20android.os.Bundle)>
pub fn[T0 : @AndroidAccounts.IsAccount, T2 : @AndroidOs.IsBundle] ContentResolver::request_sync(
  account : T0,
  authority : String,
  extras : T2,
) -> Unit {
  let args = m_content_resolver__request_sync.borrow_args(3)
  let held0 = account.as_account().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, authority)
  let held2 = extras.as_bundle().as_jobject()
  args.set_obj(2, held2)
  m_content_resolver__request_sync.invoke_static_void(args)
  args.drop_locals()
  m_content_resolver__request_sync.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
}

///|
let m_content_resolver__request_sync_sync_request : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentResolver", b"requestSync", b"(Landroid/content/SyncRequest;)V",
  true,
)

///|
/// Register a sync with the SyncManager.
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#requestSync(android.content.SyncRequest)>
pub fn[T : IsSyncRequest] ContentResolver::request_sync_sync_request(
  request : T,
) -> Unit {
  m_content_resolver__request_sync_sync_request.invoke_static_void_obj(
    request.as_sync_request().as_jobject(),
  )
}

///|
let m_content_resolver__set_is_syncable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentResolver", b"setIsSyncable", b"(Landroid/accounts/Account;Ljava/lang/String;I)V",
  true,
)

///|
/// Set whether this account/provider is syncable.
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#setIsSyncable(android.accounts.Account,%20java.lang.String,%20int)>
pub fn[T : @AndroidAccounts.IsAccount] ContentResolver::set_is_syncable(
  account : T,
  authority : String,
  syncable : Int32,
) -> Unit {
  let args = m_content_resolver__set_is_syncable.borrow_args(3)
  let held0 = account.as_account().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, authority)
  args.set_i32(2, syncable)
  m_content_resolver__set_is_syncable.invoke_static_void(args)
  args.drop_locals()
  m_content_resolver__set_is_syncable.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_content_resolver__set_master_sync_automatically : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentResolver", b"setMasterSyncAutomatically", b"(Z)V", true,
)

///|
/// Sets the global auto-sync setting that applies to all the providers and accounts.
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#setMasterSyncAutomatically(boolean)>
pub fn ContentResolver::set_master_sync_automatically(sync : Bool) -> Unit {
  let args = m_content_resolver__set_master_sync_automatically.borrow_args(1)
  args.set_bool(0, sync)
  m_content_resolver__set_master_sync_automatically.invoke_static_void(args)
  m_content_resolver__set_master_sync_automatically.release_args()
}

///|
let m_content_resolver__set_sync_automatically : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentResolver", b"setSyncAutomatically", b"(Landroid/accounts/Account;Ljava/lang/String;Z)V",
  true,
)

///|
/// Set whether or not the provider is synced when it receives a network tickle.
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#setSyncAutomatically(android.accounts.Account,%20java.lang.String,%20boolean)>
pub fn[T : @AndroidAccounts.IsAccount] ContentResolver::set_sync_automatically(
  account : T,
  authority : String,
  sync : Bool,
) -> Unit {
  let args = m_content_resolver__set_sync_automatically.borrow_args(3)
  let held0 = account.as_account().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, authority)
  args.set_bool(2, sync)
  m_content_resolver__set_sync_automatically.invoke_static_void(args)
  args.drop_locals()
  m_content_resolver__set_sync_automatically.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_content_resolver__start_sync : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentResolver", b"startSync", b"(Landroid/net/Uri;Landroid/os/Bundle;)V",
  false,
)

///|
/// Start an asynchronous sync operation.
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#startSync(android.net.Uri,%20android.os.Bundle)>
pub fn[T0 : @AndroidNet.IsUri, T1 : @AndroidOs.IsBundle] ContentResolver::start_sync(
  self : ContentResolver,
  uri : T0,
  extras : T1,
) -> Unit {
  m_content_resolver__start_sync.invoke_void_obj_obj(
    self.0,
    uri.as_uri().as_jobject(),
    extras.as_bundle().as_jobject(),
  )
}

///|
let m_content_resolver__sync_adapter_types : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentResolver", b"getSyncAdapterTypes", b"()[Landroid/content/SyncAdapterType;",
  true,
)

///|
/// Get information about the SyncAdapters that are known to the system.
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#getSyncAdapterTypes()>
pub fn ContentResolver::sync_adapter_types() -> @JniRuntime.JObjectArray[
  SyncAdapterType,
]? {
  let value = m_content_resolver__sync_adapter_types.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_content_resolver__take_persistable_uri_permission : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentResolver", b"takePersistableUriPermission", b"(Landroid/net/Uri;I)V",
  false,
)

///|
/// Take a persistable URI permission grant that has been offered.
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#takePersistableUriPermission(android.net.Uri,%20int)>
pub fn[T : @AndroidNet.IsUri] ContentResolver::take_persistable_uri_permission(
  self : ContentResolver,
  uri : T,
  mode_flags : Int32,
) -> Unit {
  m_content_resolver__take_persistable_uri_permission.invoke_void_obj_i32(
    self.0,
    uri.as_uri().as_jobject(),
    mode_flags,
  )
}

///|
let m_content_resolver__uncanonicalize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentResolver", b"uncanonicalize", b"(Landroid/net/Uri;)Landroid/net/Uri;",
  false,
)

///|
/// Given a canonical Uri previously generated by `#canonicalize`, convert it to its local non-canonical form.
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#uncanonicalize(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] ContentResolver::uncanonicalize(
  self : ContentResolver,
  url : T,
) -> @AndroidNet.Uri? {
  let value = m_content_resolver__uncanonicalize.invoke_obj_obj(
    self.0,
    url.as_uri().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_content_resolver__unregister_content_observer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentResolver", b"unregisterContentObserver", b"(Landroid/database/ContentObserver;)V",
  false,
)

///|
/// Unregisters a change observer.
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#unregisterContentObserver(android.database.ContentObserver)>
pub fn ContentResolver::unregister_content_observer(
  self : ContentResolver,
  observer : @JniRuntime.JObject,
) -> Unit {
  m_content_resolver__unregister_content_observer.invoke_void_obj(
    self.0,
    observer.as_jobject(),
  )
}

///|
let m_content_resolver__update : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentResolver", b"update", b"(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I",
  false,
)

///|
/// Update row(s) in a content URI.
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#update(android.net.Uri,%20android.content.ContentValues,%20java.lang.String,%20java.lang.String[])>
pub fn[T0 : @AndroidNet.IsUri, T1 : IsContentValues] ContentResolver::update(
  self : ContentResolver,
  uri : T0,
  values : T1?,
  where_ : String?,
  selection_args : @JniRuntime.JObjectArray[@JavaLang.JString]?,
) -> Int32 {
  let args = m_content_resolver__update.borrow_args(4)
  let held0 = uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  let held1 = match values {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_content_values().as_jobject()
  }
  args.set_obj(1, held1)
  args.set_string_opt(2, where_)
  let held3 = match selection_args {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(3, held3)
  let value = m_content_resolver__update.invoke_i32(self.0, args)
  args.drop_locals()
  m_content_resolver__update.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  value
}

///|
let m_content_resolver__update_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentResolver", b"update", b"(Landroid/net/Uri;Landroid/content/ContentValues;Landroid/os/Bundle;)I",
  false,
)

///|
/// Update row(s) in a content URI.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#update(android.net.Uri,%20android.content.ContentValues,%20android.os.Bundle)>
pub fn[T0 : @AndroidNet.IsUri, T1 : IsContentValues, T2 : @AndroidOs.IsBundle] ContentResolver::update_bundle(
  self : ContentResolver,
  uri : T0,
  values : T1?,
  extras : T2?,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_content_resolver__update_bundle.borrow_args(3)
  let held0 = uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  let held1 = match values {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_content_values().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = match extras {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_content_resolver__update_bundle.invoke_i32(self.0, args)
  m_content_resolver__update_bundle.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
pub fn ContentResolver::update_bundle_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_content_resolver__validate_sync_extras_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentResolver", b"validateSyncExtrasBundle", b"(Landroid/os/Bundle;)V",
  true,
)

///|
/// Check that only values of the following types are in the Bundle: Integer Long Boolean Float Double String Account null
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#validateSyncExtrasBundle(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] ContentResolver::validate_sync_extras_bundle(
  extras : T,
) -> Unit {
  m_content_resolver__validate_sync_extras_bundle.invoke_static_void_obj(
    extras.as_bundle().as_jobject(),
  )
}

///|
let m_content_resolver__wrap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentResolver", b"wrap", b"(Landroid/content/ContentProvider;)Landroid/content/ContentResolver;",
  true,
)

///|
/// Create a `ContentResolver` instance that redirects all its methods to the given `ContentProvider`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#wrap(android.content.ContentProvider)>
pub fn[T : IsContentProvider] ContentResolver::wrap(
  wrapped : T,
) -> ContentResolver raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_content_resolver__wrap.invoke_static_obj_obj(
    wrapped.as_content_provider().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ContentResolver::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ContentResolver::from_jobject(obj)
  }
}

///|
pub fn ContentResolver::wrap_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_content_resolver__wrap_content_provider_client : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentResolver", b"wrap", b"(Landroid/content/ContentProviderClient;)Landroid/content/ContentResolver;",
  true,
)

///|
/// Create a `ContentResolver` instance that redirects all its methods to the given `ContentProviderClient`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver#wrap(android.content.ContentProviderClient)>
pub fn[T : IsContentProviderClient] ContentResolver::wrap_content_provider_client(
  wrapped : T,
) -> ContentResolver raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_content_resolver__wrap_content_provider_client.invoke_static_obj_obj(
    wrapped.as_content_provider_client().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ContentResolver::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ContentResolver::from_jobject(obj)
  }
}

///|
pub fn ContentResolver::wrap_content_provider_client_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] ContentResolver::cast(
  obj : T,
) -> ContentResolver? {
  @JniRuntime.cast(obj.as_jobject())
}
