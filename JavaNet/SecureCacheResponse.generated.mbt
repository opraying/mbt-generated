///|
/// Docs: <https://developer.android.com/reference/java/net/SecureCacheResponse>
/// java: java.net.SecureCacheResponse
pub struct SecureCacheResponse(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SecureCacheResponse with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SecureCacheResponse with fn from_jobject(
  obj,
) {
  SecureCacheResponse(obj)
}

///|
pub impl @JniRuntime.JavaObject for SecureCacheResponse with fn static_class_name() {
  Some(b"java/net/SecureCacheResponse")
}

///|
pub impl Eq for SecureCacheResponse with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SecureCacheResponse with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SecureCacheResponse with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SecureCacheResponse with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SecureCacheResponse with Eq::{equal, not_equal}

///|
pub extend SecureCacheResponse with Hash::{hash_combine, hash}

///|
pub extend SecureCacheResponse with Show::{output, to_string}

///|
pub impl @debug.Debug for SecureCacheResponse with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SecureCacheResponse",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SecureCacheResponse with @debug.Debug::{to_repr}

///|
pub(open) trait IsSecureCacheResponse {
  fn as_secure_cache_response(Self) -> SecureCacheResponse
}

///|
pub impl IsSecureCacheResponse for SecureCacheResponse with fn as_secure_cache_response(
  self,
) {
  self
}

///|
pub extend SecureCacheResponse with IsSecureCacheResponse::{
  as_secure_cache_response,
}

///|
pub impl @JavaLang.IsObject for SecureCacheResponse with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SecureCacheResponse with @JavaLang.IsObject::{as_object}

///|
pub impl IsCacheResponse for SecureCacheResponse with fn as_cache_response(self) {
  CacheResponse::from_jobject(self.0)
}

///|
pub extend SecureCacheResponse with IsCacheResponse::{as_cache_response}

///|
let m_secure_cache_response__cipher_suite : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/SecureCacheResponse", b"getCipherSuite", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/SecureCacheResponse#getCipherSuite()>
pub fn SecureCacheResponse::cipher_suite(self : SecureCacheResponse) -> String? {
  let value = m_secure_cache_response__cipher_suite.invoke_string_0(self.0)
  value
}

///|
let m_secure_cache_response__local_certificate_chain : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/SecureCacheResponse", b"getLocalCertificateChain", b"()Ljava/util/List;",
  false,
)

///|
/// signature: ()Ljava/util/List<Ljava/security/cert/Certificate;>;
/// Docs: <https://developer.android.com/reference/java/net/SecureCacheResponse#getLocalCertificateChain()>
pub fn SecureCacheResponse::local_certificate_chain(
  self : SecureCacheResponse,
) -> @JavaUtil.List[@JavaSecurityCert.Certificate]? {
  let value = m_secure_cache_response__local_certificate_chain.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
let m_secure_cache_response__local_principal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/SecureCacheResponse", b"getLocalPrincipal", b"()Ljava/security/Principal;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/SecureCacheResponse#getLocalPrincipal()>
pub fn SecureCacheResponse::local_principal(
  self : SecureCacheResponse,
) -> @JavaSecurity.Principal? {
  let value = m_secure_cache_response__local_principal.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaSecurity.Principal::from_jobject(obj))
  }
}

///|
let m_secure_cache_response__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/SecureCacheResponse", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/SecureCacheResponse#SecureCacheResponse()>
pub fn SecureCacheResponse::new() -> SecureCacheResponse {
  let made = m_secure_cache_response__new.invoke_new_0()
  match made {
    Some(obj) => SecureCacheResponse::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SecureCacheResponse::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_secure_cache_response__peer_principal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/SecureCacheResponse", b"getPeerPrincipal", b"()Ljava/security/Principal;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/SecureCacheResponse#getPeerPrincipal()>
pub fn SecureCacheResponse::peer_principal(
  self : SecureCacheResponse,
) -> @JavaSecurity.Principal? raise @JniRuntime.JniError {
  let value = m_secure_cache_response__peer_principal.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaSecurity.Principal::from_jobject(obj))
  }
}

///|
let m_secure_cache_response__server_certificate_chain : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/SecureCacheResponse", b"getServerCertificateChain", b"()Ljava/util/List;",
  false,
)

///|
/// signature: ()Ljava/util/List<Ljava/security/cert/Certificate;>;
/// Docs: <https://developer.android.com/reference/java/net/SecureCacheResponse#getServerCertificateChain()>
pub fn SecureCacheResponse::server_certificate_chain(
  self : SecureCacheResponse,
) -> @JavaUtil.List[@JavaSecurityCert.Certificate]? raise @JniRuntime.JniError {
  let value = m_secure_cache_response__server_certificate_chain.invoke_obj_0(
    self.0,
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] SecureCacheResponse::cast(
  obj : T,
) -> SecureCacheResponse? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// signature: ()Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;
/// Docs: <https://developer.android.com/reference/java/net/CacheResponse#getHeaders()>
pub fn SecureCacheResponse::headers(
  self : SecureCacheResponse,
) -> @JavaUtil.Map[@JavaLang.JString, @JavaUtil.List[@JavaLang.JString]]? raise @JniRuntime.JniError {
  self.as_cache_response().headers()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/CacheResponse#getBody()>
pub fn SecureCacheResponse::body(
  self : SecureCacheResponse,
) -> @JavaIo.InputStream? raise @JniRuntime.JniError {
  self.as_cache_response().body()
}
