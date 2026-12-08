///|
/// PrefetchCache manages the configuration of the prefetch cache for a `Profile`.
/// Docs: <https://developer.android.com/reference/androidx/webkit/PrefetchCache>
/// java: androidx.webkit.PrefetchCache
pub struct PrefetchCache(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PrefetchCache with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PrefetchCache with fn from_jobject(obj) {
  PrefetchCache(obj)
}

///|
pub impl @JniRuntime.JavaObject for PrefetchCache with fn static_class_name() {
  Some(b"androidx/webkit/PrefetchCache")
}

///|
pub impl Eq for PrefetchCache with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PrefetchCache with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PrefetchCache with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PrefetchCache with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PrefetchCache with Eq::{equal, not_equal}

///|
pub extend PrefetchCache with Hash::{hash_combine, hash}

///|
pub extend PrefetchCache with Show::{output, to_string}

///|
pub impl @debug.Debug for PrefetchCache with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PrefetchCache",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PrefetchCache with @debug.Debug::{to_repr}

///|
pub(open) trait IsPrefetchCache {
  fn as_prefetch_cache(Self) -> PrefetchCache
}

///|
pub impl IsPrefetchCache for PrefetchCache with fn as_prefetch_cache(self) {
  self
}

///|
pub extend PrefetchCache with IsPrefetchCache::{as_prefetch_cache}

///|
pub impl @JavaLang.IsObject for PrefetchCache with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PrefetchCache with @JavaLang.IsObject::{as_object}

///|
let m_prefetch_cache__clear_max_prefetches : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/PrefetchCache", b"clearMaxPrefetches", b"()V", false,
)

///|
/// Resets the maximum number of prefetches for the current browsing session to system default.
/// Docs: <https://developer.android.com/reference/androidx/webkit/PrefetchCache#clearMaxPrefetches()>
pub fn PrefetchCache::clear_max_prefetches(self : PrefetchCache) -> Unit {
  m_prefetch_cache__clear_max_prefetches.invoke_void_0(self.0)
}

///|
let m_prefetch_cache__clear_prefetch_ttl : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/PrefetchCache", b"clearPrefetchTtl", b"()V", false,
)

///|
/// Resets the maximum prefetch Time-to-Live (TTL) in seconds for the current browsing session to the system default.
/// Docs: <https://developer.android.com/reference/androidx/webkit/PrefetchCache#clearPrefetchTtl()>
pub fn PrefetchCache::clear_prefetch_ttl(self : PrefetchCache) -> Unit {
  m_prefetch_cache__clear_prefetch_ttl.invoke_void_0(self.0)
}

///|
let m_prefetch_cache__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/PrefetchCache", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Compares this PrefetchCache with the specified object for equality.
/// Docs: <https://developer.android.com/reference/androidx/webkit/PrefetchCache#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] PrefetchCache::equals(
  self : PrefetchCache,
  obj : T?,
) -> Bool {
  let held0 = match obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_prefetch_cache__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_prefetch_cache__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/PrefetchCache", b"hashCode", b"()I", false,
)

///|
/// Returns a hash code value for the object, consistent with `#equals(Object)`.
/// Docs: <https://developer.android.com/reference/androidx/webkit/PrefetchCache#hashCode()>
pub fn PrefetchCache::hash_code(self : PrefetchCache) -> Int32 {
  let value = m_prefetch_cache__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_prefetch_cache__max_prefetches : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/PrefetchCache", b"getMaxPrefetches", b"()I", false,
)

///|
/// Returns maximum prefetches set for this Profile.
/// Docs: <https://developer.android.com/reference/androidx/webkit/PrefetchCache#getMaxPrefetches()>
pub fn PrefetchCache::max_prefetches(self : PrefetchCache) -> Int32 {
  let value = m_prefetch_cache__max_prefetches.invoke_i32_0(self.0)
  value
}

///|
let m_prefetch_cache__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/PrefetchCache", b"<init>", b"(Ljava/lang/String;Lorg/chromium/support_lib_boundary/ProfileBoundaryInterface;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/PrefetchCache#PrefetchCache(java.lang.String,%20org.chromium.support_lib_boundary.ProfileBoundaryInterface)>
pub fn[T : @OrgChromiumSupport_lib_boundary.IsProfileBoundaryInterface] PrefetchCache::new(
  profile_name : String,
  profile_impl : T,
) -> PrefetchCache {
  let args = m_prefetch_cache__new.borrow_args(2)
  args.set_string(0, profile_name)
  let held1 = profile_impl.as_profile_boundary_interface().as_jobject()
  args.set_obj(1, held1)
  let made = m_prefetch_cache__new.invoke_new(args)
  args.drop_locals()
  m_prefetch_cache__new.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => PrefetchCache::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PrefetchCache::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_prefetch_cache__prefetch_ttl_seconds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/PrefetchCache", b"getPrefetchTtlSeconds", b"()I", false,
)

///|
/// Returns Prefetch TTL in Seconds set for this Profile.
/// Docs: <https://developer.android.com/reference/androidx/webkit/PrefetchCache#getPrefetchTtlSeconds()>
pub fn PrefetchCache::prefetch_ttl_seconds(self : PrefetchCache) -> Int32 {
  let value = m_prefetch_cache__prefetch_ttl_seconds.invoke_i32_0(self.0)
  value
}

///|
let m_prefetch_cache__prefetch_url_async : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/PrefetchCache", b"prefetchUrlAsync", b"(Ljava/lang/String;Landroid/os/CancellationSignal;Ljava/util/concurrent/Executor;Landroidx/webkit/WebViewOutcomeReceiver;)V",
  false,
)

///|
/// Starts a URL prefetch request.
/// signature: (Ljava/lang/String;Landroid/os/CancellationSignal;Ljava/util/concurrent/Executor;Landroidx/webkit/WebViewOutcomeReceiver<Landroidx/webkit/PrefetchResult;Landroidx/webkit/PrefetchException;>;)V
/// Docs: <https://developer.android.com/reference/androidx/webkit/PrefetchCache#prefetchUrlAsync(java.lang.String,%20android.os.CancellationSignal,%20java.util.concurrent.Executor,%20androidx.webkit.WebViewOutcomeReceiver)>
pub fn[
  T1 : @AndroidOs.IsCancellationSignal,
  T2 : @JavaUtilConcurrent.IsExecutor,
  T3 : IsWebViewOutcomeReceiver,
] PrefetchCache::prefetch_url_async(
  self : PrefetchCache,
  url : String,
  cancellation_signal : T1?,
  callback_executor : T2?,
  outcome_receiver : T3,
) -> Unit {
  let args = m_prefetch_cache__prefetch_url_async.borrow_args(4)
  args.set_string(0, url)
  let held1 = match cancellation_signal {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_cancellation_signal().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = match callback_executor {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_executor().as_jobject()
  }
  args.set_obj(2, held2)
  let held3 = outcome_receiver.as_web_view_outcome_receiver().as_jobject()
  args.set_obj(3, held3)
  m_prefetch_cache__prefetch_url_async.invoke_void(self.0, args)
  args.drop_locals()
  m_prefetch_cache__prefetch_url_async.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
}

///|
let m_prefetch_cache__prefetch_url_async_prefetch_parameters_web_view_outcome_receiver : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/PrefetchCache", b"prefetchUrlAsync", b"(Ljava/lang/String;Landroid/os/CancellationSignal;Ljava/util/concurrent/Executor;Landroidx/webkit/PrefetchParameters;Landroidx/webkit/WebViewOutcomeReceiver;)V",
  false,
)

///|
/// Starts a URL prefetch request.
/// signature: (Ljava/lang/String;Landroid/os/CancellationSignal;Ljava/util/concurrent/Executor;Landroidx/webkit/PrefetchParameters;Landroidx/webkit/WebViewOutcomeReceiver<Landroidx/webkit/PrefetchResult;Landroidx/webkit/PrefetchException;>;)V
/// Docs: <https://developer.android.com/reference/androidx/webkit/PrefetchCache#prefetchUrlAsync(java.lang.String,%20android.os.CancellationSignal,%20java.util.concurrent.Executor,%20androidx.webkit.PrefetchParameters,%20androidx.webkit.WebViewOutcomeReceiver)>
pub fn[
  T1 : @AndroidOs.IsCancellationSignal,
  T2 : @JavaUtilConcurrent.IsExecutor,
  T3 : IsPrefetchParameters,
  T4 : IsWebViewOutcomeReceiver,
] PrefetchCache::prefetch_url_async_prefetch_parameters_web_view_outcome_receiver(
  self : PrefetchCache,
  url : String,
  cancellation_signal : T1?,
  callback_executor : T2?,
  prefetch_parameters : T3,
  outcome_receiver : T4,
) -> Unit {
  let args = m_prefetch_cache__prefetch_url_async_prefetch_parameters_web_view_outcome_receiver.borrow_args(
    5,
  )
  args.set_string(0, url)
  let held1 = match cancellation_signal {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_cancellation_signal().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = match callback_executor {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_executor().as_jobject()
  }
  args.set_obj(2, held2)
  let held3 = prefetch_parameters.as_prefetch_parameters().as_jobject()
  args.set_obj(3, held3)
  let held4 = outcome_receiver.as_web_view_outcome_receiver().as_jobject()
  args.set_obj(4, held4)
  m_prefetch_cache__prefetch_url_async_prefetch_parameters_web_view_outcome_receiver.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_prefetch_cache__prefetch_url_async_prefetch_parameters_web_view_outcome_receiver.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
}

///|
let m_prefetch_cache__set_max_prefetches : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/PrefetchCache", b"setMaxPrefetches", b"(I)V", false,
)

///|
/// Sets the maximum number of prefetches for the current browsing session.
/// Docs: <https://developer.android.com/reference/androidx/webkit/PrefetchCache#setMaxPrefetches(int)>
pub fn PrefetchCache::set_max_prefetches(
  self : PrefetchCache,
  max_prefetches : Int32,
) -> Unit {
  m_prefetch_cache__set_max_prefetches.invoke_void_i32(self.0, max_prefetches)
}

///|
let m_prefetch_cache__set_prefetch_ttl_seconds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/PrefetchCache", b"setPrefetchTtlSeconds", b"(I)V", false,
)

///|
/// Sets the maximum prefetch Time-to-Live (TTL) in seconds for the current browsing session.
/// Docs: <https://developer.android.com/reference/androidx/webkit/PrefetchCache#setPrefetchTtlSeconds(int)>
pub fn PrefetchCache::set_prefetch_ttl_seconds(
  self : PrefetchCache,
  prefetch_ttl_seconds : Int32,
) -> Unit {
  m_prefetch_cache__set_prefetch_ttl_seconds.invoke_void_i32(
    self.0,
    prefetch_ttl_seconds,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] PrefetchCache::cast(
  obj : T,
) -> PrefetchCache? {
  @JniRuntime.cast(obj.as_jobject())
}
