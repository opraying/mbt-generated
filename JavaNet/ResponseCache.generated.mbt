///|
/// Docs: <https://developer.android.com/reference/java/net/ResponseCache>
/// java: java.net.ResponseCache
pub struct ResponseCache(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ResponseCache with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ResponseCache with fn from_jobject(obj) {
  ResponseCache(obj)
}

///|
pub impl @JniRuntime.JavaObject for ResponseCache with fn static_class_name() {
  Some(b"java/net/ResponseCache")
}

///|
pub impl Eq for ResponseCache with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ResponseCache with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ResponseCache with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ResponseCache with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ResponseCache with Eq::{equal, not_equal}

///|
pub extend ResponseCache with Hash::{hash_combine, hash}

///|
pub extend ResponseCache with Show::{output, to_string}

///|
pub impl @debug.Debug for ResponseCache with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ResponseCache",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ResponseCache with @debug.Debug::{to_repr}

///|
pub(open) trait IsResponseCache {
  fn as_response_cache(Self) -> ResponseCache
}

///|
pub impl IsResponseCache for ResponseCache with fn as_response_cache(self) {
  self
}

///|
pub extend ResponseCache with IsResponseCache::{as_response_cache}

///|
pub impl @JavaLang.IsObject for ResponseCache with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ResponseCache with @JavaLang.IsObject::{as_object}

///|
let m_response_cache__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/ResponseCache", b"get", b"(Ljava/net/URI;Ljava/lang/String;Ljava/util/Map;)Ljava/net/CacheResponse;",
  false,
)

///|
/// signature: (Ljava/net/URI;Ljava/lang/String;Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;)Ljava/net/CacheResponse;
/// Docs: <https://developer.android.com/reference/java/net/ResponseCache#get(java.net.URI,%20java.lang.String,%20java.util.Map)>
pub fn[T0 : IsURI, T2 : @JavaUtil.IsMap] ResponseCache::get(
  self : ResponseCache,
  arg0 : T0,
  arg1 : String,
  arg2 : T2,
) -> CacheResponse? raise @JniRuntime.JniError {
  let args = m_response_cache__get.borrow_args(3)
  let held0 = arg0.as_uri().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, arg1)
  let held2 = arg2.as_map().as_jobject()
  args.set_obj(2, held2)
  let value = m_response_cache__get.invoke_obj(self.0, args)
  args.drop_locals()
  m_response_cache__get.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(CacheResponse::from_jobject(obj))
  }
}

///|
let m_response_cache__get_default : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/ResponseCache", b"getDefault", b"()Ljava/net/ResponseCache;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/ResponseCache#getDefault()>
pub fn ResponseCache::get_default() -> ResponseCache? {
  let value = m_response_cache__get_default.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(ResponseCache::from_jobject(obj))
  }
}

///|
let m_response_cache__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/ResponseCache", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/ResponseCache#ResponseCache()>
pub fn ResponseCache::new() -> ResponseCache {
  let made = m_response_cache__new.invoke_new_0()
  match made {
    Some(obj) => ResponseCache::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ResponseCache::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_response_cache__put : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/ResponseCache", b"put", b"(Ljava/net/URI;Ljava/net/URLConnection;)Ljava/net/CacheRequest;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/ResponseCache#put(java.net.URI,%20java.net.URLConnection)>
pub fn[T0 : IsURI, T1 : IsURLConnection] ResponseCache::put(
  self : ResponseCache,
  arg0 : T0,
  arg1 : T1,
) -> CacheRequest? raise @JniRuntime.JniError {
  let value = m_response_cache__put.invoke_obj_obj_obj(
    self.0,
    arg0.as_uri().as_jobject(),
    arg1.as_url_connection().as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(CacheRequest::from_jobject(obj))
  }
}

///|
let m_response_cache__set_default : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/ResponseCache", b"setDefault", b"(Ljava/net/ResponseCache;)V", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/ResponseCache#setDefault(java.net.ResponseCache)>
pub fn[T : IsResponseCache] ResponseCache::set_default(
  response_cache : T,
) -> Unit {
  m_response_cache__set_default.invoke_static_void_obj(
    response_cache.as_response_cache().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ResponseCache::cast(
  obj : T,
) -> ResponseCache? {
  @JniRuntime.cast(obj.as_jobject())
}
