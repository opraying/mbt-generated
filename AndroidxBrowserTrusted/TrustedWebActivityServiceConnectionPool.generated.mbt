///|
/// A TrustedWebActivityServiceConnectionPool will be used by a Trusted Web Activity provider and takes care of connecting to and communicating with `TrustedWebActivityService`s.
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityServiceConnectionPool>
/// java: androidx.browser.trusted.TrustedWebActivityServiceConnectionPool
pub struct TrustedWebActivityServiceConnectionPool(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TrustedWebActivityServiceConnectionPool with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TrustedWebActivityServiceConnectionPool with fn from_jobject(
  obj,
) {
  TrustedWebActivityServiceConnectionPool(obj)
}

///|
pub impl @JniRuntime.JavaObject for TrustedWebActivityServiceConnectionPool with fn static_class_name() {
  Some(b"androidx/browser/trusted/TrustedWebActivityServiceConnectionPool")
}

///|
pub impl Eq for TrustedWebActivityServiceConnectionPool with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for TrustedWebActivityServiceConnectionPool with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TrustedWebActivityServiceConnectionPool with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TrustedWebActivityServiceConnectionPool with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TrustedWebActivityServiceConnectionPool with Eq::{equal, not_equal}

///|
pub extend TrustedWebActivityServiceConnectionPool with Hash::{
  hash_combine,
  hash,
}

///|
pub extend TrustedWebActivityServiceConnectionPool with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for TrustedWebActivityServiceConnectionPool with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "TrustedWebActivityServiceConnectionPool",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TrustedWebActivityServiceConnectionPool with @debug.Debug::{to_repr}

///|
pub(open) trait IsTrustedWebActivityServiceConnectionPool {
  fn as_trusted_web_activity_service_connection_pool(Self) -> TrustedWebActivityServiceConnectionPool
}

///|
pub impl IsTrustedWebActivityServiceConnectionPool for TrustedWebActivityServiceConnectionPool with fn as_trusted_web_activity_service_connection_pool(
  self,
) {
  self
}

///|
pub extend TrustedWebActivityServiceConnectionPool with IsTrustedWebActivityServiceConnectionPool::{
  as_trusted_web_activity_service_connection_pool,
}

///|
pub impl @JavaLang.IsObject for TrustedWebActivityServiceConnectionPool with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TrustedWebActivityServiceConnectionPool with @JavaLang.IsObject::{
  as_object,
}

///|
let m_trusted_web_activity_service_connection_pool__connect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/trusted/TrustedWebActivityServiceConnectionPool", b"connect",
  b"(Landroid/net/Uri;Ljava/util/Set;Ljava/util/concurrent/Executor;)Lcom/google/common/util/concurrent/ListenableFuture;",
  false,
)

///|
/// Connects to the appropriate `TrustedWebActivityService` or uses an existing connection if available and runs code once connected.
/// signature: (Landroid/net/Uri;Ljava/util/Set<Landroidx/browser/trusted/Token;>;Ljava/util/concurrent/Executor;)Lcom/google/common/util/concurrent/ListenableFuture<Landroidx/browser/trusted/TrustedWebActivityServiceConnection;>;
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityServiceConnectionPool#connect(android.net.Uri,%20java.util.Set,%20java.util.concurrent.Executor)>
pub fn[
  T0 : @AndroidNet.IsUri,
  T1 : @JavaUtil.IsSet,
  T2 : @JavaUtilConcurrent.IsExecutor,
] TrustedWebActivityServiceConnectionPool::connect(
  self : TrustedWebActivityServiceConnectionPool,
  scope : T0,
  possible_packages : T1,
  executor : T2,
) -> @ComGoogleCommonUtilConcurrent.ListenableFuture[
  TrustedWebActivityServiceConnection,
] {
  let args = m_trusted_web_activity_service_connection_pool__connect.borrow_args(
    3,
  )
  let held0 = scope.as_uri().as_jobject()
  args.set_obj(0, held0)
  let held1 = possible_packages.as_set().as_jobject()
  args.set_obj(1, held1)
  let held2 = executor.as_executor().as_jobject()
  args.set_obj(2, held2)
  let value = m_trusted_web_activity_service_connection_pool__connect.invoke_obj(
    self.0,
    args,
  )
  m_trusted_web_activity_service_connection_pool__connect.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      @ComGoogleCommonUtilConcurrent.ListenableFuture::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @ComGoogleCommonUtilConcurrent.ListenableFuture::from_jobject(obj)
  }
}

///|
let m_trusted_web_activity_service_connection_pool__create : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/trusted/TrustedWebActivityServiceConnectionPool", b"create",
  b"(Landroid/content/Context;)Landroidx/browser/trusted/TrustedWebActivityServiceConnectionPool;",
  true,
)

///|
/// Creates a TrustedWebActivityServiceConnectionPool.
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityServiceConnectionPool#create(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] TrustedWebActivityServiceConnectionPool::create(
  context : T,
) -> TrustedWebActivityServiceConnectionPool {
  let value = m_trusted_web_activity_service_connection_pool__create.invoke_static_obj_obj(
    context.as_context().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TrustedWebActivityServiceConnectionPool::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => TrustedWebActivityServiceConnectionPool::from_jobject(obj)
  }
}

///|
let m_trusted_web_activity_service_connection_pool__service_exists_for_scope : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/trusted/TrustedWebActivityServiceConnectionPool", b"serviceExistsForScope",
  b"(Landroid/net/Uri;Ljava/util/Set;)Z", false,
)

///|
/// Checks if a TrustedWebActivityService exists to handle requests for the given scope and origin.
/// signature: (Landroid/net/Uri;Ljava/util/Set<Landroidx/browser/trusted/Token;>;)Z
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityServiceConnectionPool#serviceExistsForScope(android.net.Uri,%20java.util.Set)>
pub fn[T0 : @AndroidNet.IsUri, T1 : @JavaUtil.IsSet] TrustedWebActivityServiceConnectionPool::service_exists_for_scope(
  self : TrustedWebActivityServiceConnectionPool,
  scope : T0,
  possible_packages : T1,
) -> Bool {
  let args = m_trusted_web_activity_service_connection_pool__service_exists_for_scope.borrow_args(
    2,
  )
  let held0 = scope.as_uri().as_jobject()
  args.set_obj(0, held0)
  let held1 = possible_packages.as_set().as_jobject()
  args.set_obj(1, held1)
  let value = m_trusted_web_activity_service_connection_pool__service_exists_for_scope.invoke_bool(
    self.0,
    args,
  )
  m_trusted_web_activity_service_connection_pool__service_exists_for_scope.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] TrustedWebActivityServiceConnectionPool::cast(
  obj : T,
) -> TrustedWebActivityServiceConnectionPool? {
  @JniRuntime.cast(obj.as_jobject())
}
