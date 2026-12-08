///|
/// HttpCache manages the configuration of the HTTP cache for a `Profile`.
/// Docs: <https://developer.android.com/reference/androidx/webkit/HttpCache>
/// java: androidx.webkit.HttpCache
pub struct HttpCache(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for HttpCache with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for HttpCache with fn from_jobject(obj) {
  HttpCache(obj)
}

///|
pub impl @JniRuntime.JavaObject for HttpCache with fn static_class_name() {
  Some(b"androidx/webkit/HttpCache")
}

///|
pub impl Eq for HttpCache with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for HttpCache with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for HttpCache with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend HttpCache with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend HttpCache with Eq::{equal, not_equal}

///|
pub extend HttpCache with Hash::{hash_combine, hash}

///|
pub extend HttpCache with Show::{output, to_string}

///|
pub impl @debug.Debug for HttpCache with fn to_repr(self) {
  @debug.Repr::opaque_("HttpCache", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend HttpCache with @debug.Debug::{to_repr}

///|
pub(open) trait IsHttpCache {
  fn as_http_cache(Self) -> HttpCache
}

///|
pub impl IsHttpCache for HttpCache with fn as_http_cache(self) {
  self
}

///|
pub extend HttpCache with IsHttpCache::{as_http_cache}

///|
pub impl @JavaLang.IsObject for HttpCache with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend HttpCache with @JavaLang.IsObject::{as_object}

///|
let m_http_cache__default_quota_bytes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/HttpCache", b"getDefaultQuotaBytes", b"()J", false,
)

///|
/// Returns the default HTTP cache quota in bytes.
/// Docs: <https://developer.android.com/reference/androidx/webkit/HttpCache#getDefaultQuotaBytes()>
pub fn HttpCache::default_quota_bytes(self : HttpCache) -> Int64 {
  let value = m_http_cache__default_quota_bytes.invoke_i64_0(self.0)
  value
}

///|
let m_http_cache__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/HttpCache", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Compares this HttpCache with the specified object for equality.
/// Docs: <https://developer.android.com/reference/androidx/webkit/HttpCache#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] HttpCache::equals(
  self : HttpCache,
  obj : T?,
) -> Bool {
  let held0 = match obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_http_cache__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_http_cache__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/HttpCache", b"hashCode", b"()I", false,
)

///|
/// Returns a hash code value for the object, consistent with `#equals(Object)`.
/// Docs: <https://developer.android.com/reference/androidx/webkit/HttpCache#hashCode()>
pub fn HttpCache::hash_code(self : HttpCache) -> Int32 {
  let value = m_http_cache__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_http_cache__is_using_default_quota : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/HttpCache", b"isUsingDefaultQuota", b"()Z", false,
)

///|
/// Returns whether the cache quota is being automatically managed by WebView.
/// Docs: <https://developer.android.com/reference/androidx/webkit/HttpCache#isUsingDefaultQuota()>
pub fn HttpCache::is_using_default_quota(self : HttpCache) -> Bool {
  let value = m_http_cache__is_using_default_quota.invoke_bool_0(self.0)
  value
}

///|
let m_http_cache__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/HttpCache", b"<init>", b"(Ljava/lang/String;Lorg/chromium/support_lib_boundary/HttpCacheBoundaryInterface;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/HttpCache#HttpCache(java.lang.String,%20org.chromium.support_lib_boundary.HttpCacheBoundaryInterface)>
pub fn[T : @OrgChromiumSupport_lib_boundary.IsHttpCacheBoundaryInterface] HttpCache::new(
  profile_name : String,
  http_cache_impl : T,
) -> HttpCache {
  let args = m_http_cache__new.borrow_args(2)
  args.set_string(0, profile_name)
  let held1 = http_cache_impl.as_http_cache_boundary_interface().as_jobject()
  args.set_obj(1, held1)
  let made = m_http_cache__new.invoke_new(args)
  args.drop_locals()
  m_http_cache__new.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => HttpCache::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      HttpCache::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_http_cache__quota_bytes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/HttpCache", b"getQuotaBytes", b"()J", false,
)

///|
/// Returns the current cache quota in bytes.
/// Docs: <https://developer.android.com/reference/androidx/webkit/HttpCache#getQuotaBytes()>
pub fn HttpCache::quota_bytes(self : HttpCache) -> Int64 {
  let value = m_http_cache__quota_bytes.invoke_i64_0(self.0)
  value
}

///|
let m_http_cache__set_quota_bytes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/HttpCache", b"setQuotaBytes", b"(J)V", false,
)

///|
/// Sets the HTTP cache quota in bytes.
/// Docs: <https://developer.android.com/reference/androidx/webkit/HttpCache#setQuotaBytes(long)>
pub fn HttpCache::set_quota_bytes(
  self : HttpCache,
  quota_in_bytes : Int64,
) -> Unit {
  m_http_cache__set_quota_bytes.invoke_void_i64(self.0, quota_in_bytes)
}

///|
let m_http_cache__use_default_quota : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/HttpCache", b"useDefaultQuota", b"()V", false,
)

///|
/// Use WebView's default automatic cache quota sizing.
/// Docs: <https://developer.android.com/reference/androidx/webkit/HttpCache#useDefaultQuota()>
pub fn HttpCache::use_default_quota(self : HttpCache) -> Unit {
  m_http_cache__use_default_quota.invoke_void_0(self.0)
}

///|
pub fn[T : @JniRuntime.JavaObject] HttpCache::cast(obj : T) -> HttpCache? {
  @JniRuntime.cast(obj.as_jobject())
}
