///|
/// Docs: <https://developer.android.com/reference/java/net/CacheResponse>
/// java: java.net.CacheResponse
pub struct CacheResponse(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CacheResponse with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CacheResponse with fn from_jobject(obj) {
  CacheResponse(obj)
}

///|
pub impl @JniRuntime.JavaObject for CacheResponse with fn static_class_name() {
  Some(b"java/net/CacheResponse")
}

///|
pub impl Eq for CacheResponse with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CacheResponse with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CacheResponse with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CacheResponse with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CacheResponse with Eq::{equal, not_equal}

///|
pub extend CacheResponse with Hash::{hash_combine, hash}

///|
pub extend CacheResponse with Show::{output, to_string}

///|
pub impl @debug.Debug for CacheResponse with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CacheResponse",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CacheResponse with @debug.Debug::{to_repr}

///|
pub(open) trait IsCacheResponse {
  fn as_cache_response(Self) -> CacheResponse
}

///|
pub impl IsCacheResponse for CacheResponse with fn as_cache_response(self) {
  self
}

///|
pub extend CacheResponse with IsCacheResponse::{as_cache_response}

///|
pub impl @JavaLang.IsObject for CacheResponse with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CacheResponse with @JavaLang.IsObject::{as_object}

///|
let m_cache_response__body : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/CacheResponse", b"getBody", b"()Ljava/io/InputStream;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/CacheResponse#getBody()>
pub fn CacheResponse::body(
  self : CacheResponse,
) -> @JavaIo.InputStream? raise @JniRuntime.JniError {
  let value = m_cache_response__body.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaIo.InputStream::from_jobject(obj))
  }
}

///|
let m_cache_response__headers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/CacheResponse", b"getHeaders", b"()Ljava/util/Map;", false,
)

///|
/// signature: ()Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;
/// Docs: <https://developer.android.com/reference/java/net/CacheResponse#getHeaders()>
pub fn CacheResponse::headers(
  self : CacheResponse,
) -> @JavaUtil.Map[@JavaLang.JString, @JavaUtil.List[@JavaLang.JString]]? raise @JniRuntime.JniError {
  let value = m_cache_response__headers.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Map::from_jobject(obj))
  }
}

///|
let m_cache_response__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/CacheResponse", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/CacheResponse#CacheResponse()>
pub fn CacheResponse::new() -> CacheResponse {
  let made = m_cache_response__new.invoke_new_0()
  match made {
    Some(obj) => CacheResponse::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CacheResponse::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] CacheResponse::cast(
  obj : T,
) -> CacheResponse? {
  @JniRuntime.cast(obj.as_jobject())
}
