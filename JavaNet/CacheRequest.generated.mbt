///|
/// Docs: <https://developer.android.com/reference/java/net/CacheRequest>
/// java: java.net.CacheRequest
pub struct CacheRequest(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CacheRequest with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CacheRequest with fn from_jobject(obj) {
  CacheRequest(obj)
}

///|
pub impl @JniRuntime.JavaObject for CacheRequest with fn static_class_name() {
  Some(b"java/net/CacheRequest")
}

///|
pub impl Eq for CacheRequest with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CacheRequest with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CacheRequest with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CacheRequest with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CacheRequest with Eq::{equal, not_equal}

///|
pub extend CacheRequest with Hash::{hash_combine, hash}

///|
pub extend CacheRequest with Show::{output, to_string}

///|
pub impl @debug.Debug for CacheRequest with fn to_repr(self) {
  @debug.Repr::opaque_("CacheRequest", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend CacheRequest with @debug.Debug::{to_repr}

///|
pub(open) trait IsCacheRequest {
  fn as_cache_request(Self) -> CacheRequest
}

///|
pub impl IsCacheRequest for CacheRequest with fn as_cache_request(self) {
  self
}

///|
pub extend CacheRequest with IsCacheRequest::{as_cache_request}

///|
pub impl @JavaLang.IsObject for CacheRequest with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CacheRequest with @JavaLang.IsObject::{as_object}

///|
let m_cache_request__abort : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/CacheRequest", b"abort", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/CacheRequest#abort()>
pub fn CacheRequest::abort(self : CacheRequest) -> Unit {
  m_cache_request__abort.invoke_void_0(self.0)
}

///|
let m_cache_request__body : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/CacheRequest", b"getBody", b"()Ljava/io/OutputStream;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/CacheRequest#getBody()>
pub fn CacheRequest::body(
  self : CacheRequest,
) -> @JavaIo.OutputStream? raise @JniRuntime.JniError {
  let value = m_cache_request__body.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaIo.OutputStream::from_jobject(obj))
  }
}

///|
let m_cache_request__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/CacheRequest", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/CacheRequest#CacheRequest()>
pub fn CacheRequest::new() -> CacheRequest {
  let made = m_cache_request__new.invoke_new_0()
  match made {
    Some(obj) => CacheRequest::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CacheRequest::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] CacheRequest::cast(obj : T) -> CacheRequest? {
  @JniRuntime.cast(obj.as_jobject())
}
